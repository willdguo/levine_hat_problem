import Levine.RankSixSigned.Bank
import Levine.LowSignedMachine
import Levine.GradientSyndrome

/-! For a fixed layout, one bit plane carries a binary digit of the signed
score at all 1,024 orientations. Summing the shifted planes over every hat
word verifies all orientations in a single integer calculation. -/
namespace Levine.RankSixSigned

open LowSigned GradientPacked SpaceCensus.Packed

structure Input where
  stars : List ℕ
  layout : Layout
  survivor : Fin 1024
  tags : Array ℕ

def Input.width (r : Input) (x : Fin (2^r.layout.count)) : List ℕ :=
  (bank r.tags[x.val]!).table.map (shift (code (GradientSyndrome.key (r.layout.negAt x.val))))

def Input.total (r : Input) : List ℕ :=
  (List.ofFn r.width).foldr GraphPlanes.plus []

def Input.check (r : Input) : Bool :=
  (List.finRange (2^r.layout.count)).all (fun x => (bank r.tags[x.val]!).cut == r.layout.cutAt x.val) &&
    (((below r.total (6*2^r.layout.count+1) ||| 2^r.survivor.val) &&& nativeMask) == nativeMask)

open private read_eq from Levine.LowSignedBrackets

theorem Input.value_total (r : Input) (z : Fin 1024) :
    value r.total (code z) = ((List.ofFn r.width).map (fun p => value p (code z))).sum := by
  have plusRead (a b : List ℕ) : value (GraphPlanes.plus a b) (code z) =
      value a (code z) + value b (code z) := by
    rw [← read_eq _ z, GraphPlanes.read_plus, read_eq _ z, read_eq _ z]
  have totalRead (ps : List (List ℕ)) : value (ps.foldr GraphPlanes.plus []) (code z) =
      (ps.map fun p => value p (code z)).sum := by
    induction ps with
    | nil => rfl
    | cons a ps ih => simp only [List.foldr_cons, List.map_cons, List.sum_cons, plusRead, ih]
  exact totalRead _

structure Certificate where
  row : Input
  checked : row.check = true

end Levine.RankSixSigned
