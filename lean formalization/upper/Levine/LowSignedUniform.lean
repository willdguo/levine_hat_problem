import Levine.LowSigned
import Levine.LowSignedProfile
import Levine.GradientSyndrome

/-! One oscillation table is shared by every occurrence of its cut.
XOR by the verified syndrome of the second-endpoint signs transports
that table to all 1,024 orientations in one addition. -/
namespace Levine.LowSigned

open Anchor CutSpace GradientMask GradientMixture GradientPacked GradientPackedTable
open SpaceCensus SpaceCensus.Packed Finset
open scoped BigOperators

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

private theorem uniform_spread (c n : ℕ) : spreadBound (fun _ => 1) c n=8*distanceRange c n := by
  rw [←GradientMixture.spread_eq]
  exact GradientMask.uniform_spread _ _

theorem Layout.uniform_paid (L : Layout) (bank : ℕ → Profile) (tags : Array ℕ) (exception : ℕ)
    (ok : L.uniformOK bank tags exception=true) (z : Fin 1024) (standard : exception.testBit z.val=false) :
    L.Paid (fun _ => 1) z := by
  obtain ⟨agrees,bound⟩ := Bool.and_eq_true_iff.mp ok
  have row (x : Fin (2^L.count)) : spreadBound (fun _ => 1) (L.cutAt x.val)
      (orientation z.val ^^^ L.negAt x.val) ≤ 8*(value (L.rowTable bank tags x) (code z):ℤ) := by
    let p := bank tags[x.val]!
    let k := GradientSyndrome.key (L.negAt x.val)
    have same : p.cut=L.cutAt x.val := beq_iff_eq.mp (List.all_eq_true.mp agrees x (List.mem_finRange x))
    rw [uniform_spread,orientation_eq,translated_range _ _ _ _ (GradientSyndrome.key_equivalent _ _),←same]
    apply mul_le_mul_of_nonneg_left _ (by decide)
    have h := table_bound p.cut p.table p.checked (xorIndex z k)
    unfold Layout.rowTable
    rw [value_shift]
    exact h
  have h := congrArg (fun a : ℕ => a.testBit z.val) (beq_iff_eq.mp bound)
  have hz : nativeMask.testBit z.val=true := (Nat.testBit_two_pow_sub_one 1024 z.val).trans (decide_eq_true z.isLt)
  simp only [Nat.testBit_and,Nat.testBit_or,hz,standard,Bool.and_true,Bool.or_false] at h
  have cap := Nat.le_of_lt_succ ((below_spec _ _ (code z)).mp h)
  rw [Layout.totalTable,balanced_value,List.map_ofFn,List.sum_ofFn] at cap
  have boundWords : (∑ x : Fin (2^L.count),(value (L.rowTable bank tags x) (code z):ℤ))≤6*((2^L.count:ℕ):ℤ) := by
    exact_mod_cast cap
  have all := Finset.sum_le_sum (s:=univ) (fun x _ => row x)
  rw [←Finset.mul_sum] at all
  unfold Layout.Paid
  simp only [Nat.cast_one,Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul,mul_one]
  change 5*(∑ r : Fin (2^L.count),spreadBound (fun _ => 1) (L.cutAt r.val)
    (orientation z.val ^^^ L.negAt r.val)) ≤ 16*((2^L.count:ℕ):ℤ)*15
  linear_combination 5*all+40*boundWords

end Levine.LowSigned
