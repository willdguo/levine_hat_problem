import Levine.LowSignedMachine
import Levine.LowSignedProfile
import Levine.GradientSyndrome

/-! Packed cut-width tables for all normalized orientations of one layout. -/
namespace Levine.LowSigned

open GradientPacked GradientPackedTable SpaceCensus SpaceCensus.Packed

set_option maxRecDepth 65536
set_option maxHeartbeats 12000000
set_option exponentiation.threshold 4096

def Layout.rowTable (L : Layout) (bank : ℕ → Profile) (tags : Array ℕ)
    (x : Fin (2^L.count)) : Planes :=
  (bank tags[x.val]!).table.map (shift (code (GradientSyndrome.key (L.negAt x.val))))

private def pairTables : List Planes → List Planes
  | a::b::xs => plus a b :: pairTables xs
  | xs => xs

private theorem pairTables_value (z : Code) : ∀ xs : List Planes,
    ((pairTables xs).map (fun p => value p z)).sum=(xs.map (fun p => value p z)).sum
  | [] => rfl
  | [_] => rfl
  | a::b::xs => by simp [pairTables,plus_value,pairTables_value z xs,Nat.add_assoc]

private def balanced : ℕ → List Planes → Planes
  | 0,xs => total xs
  | d+1,xs => balanced d (pairTables xs)

private theorem balanced_value (depth : ℕ) (xs : List Planes) (z : Code) :
    value (balanced depth xs) z=(xs.map (fun p => value p z)).sum := by
  induction depth generalizing xs with
  | zero => exact total_value xs z
  | succ _ ih => exact (ih (pairTables xs)).trans (pairTables_value z xs)

def Layout.totalTable (L : Layout) (bank : ℕ → Profile) (tags : Array ℕ) : Planes :=
  balanced L.count (List.ofFn (L.rowTable bank tags))

def Layout.uniformOK (L : Layout) (bank : ℕ → Profile) (tags : Array ℕ) (exception : ℕ) :=
  (List.finRange (2^L.count)).all (fun x => (bank tags[x.val]!).cut==L.cutAt x.val) &&
    (((below (L.totalTable bank tags) (6*2^L.count+1) ||| exception) &&& nativeMask)==nativeMask)

end Levine.LowSigned
