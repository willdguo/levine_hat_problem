import Levine.LocalDoubleFast
import Levine.LocalDoubleRouting

/-! The fast checker constructs its incidence words by doubling. Equality
of the two tables for a rank suffices for all prices, all minor witnesses
and every routing table in that rank. -/
namespace Levine.LocalDoubleCut.Fast

open SpaceCensus PhysicalCutMasks
open private lookupCost from Levine.RankFiveMass
open private budget pointed from Levine.LocalDoubleFast
open private checkIndex index from Levine.LocalDoubleRouting

private theorem same_lookup (b : Basis) (w : Code) :
    MiddleRankCosts.lookup b w = lookupCost b w := by
  induction b generalizing w with
  | nil => rfl
  | cons a b ih => simp only [MiddleRankCosts.lookup, lookupCost, ih]

private theorem same_pairs (r : ℕ) (xs : List (Fin 16)) :
    pairs r xs = DoubleCutMasks.pairs r xs := by
  match xs with
  | [] => rfl
  | [_] => rfl
  | [_,_] => rfl
  | _::_::_::_ => rfl

structure Agrees {r : ℕ} (g : Geometry r) : Prop where
  bits : ∀ x, g.normal x = normal x
  digits : ∀ x, g.matrix x = matrix x

variable {r : ℕ} {g : Geometry r}

theorem data_eq (h : Agrees g) (L k : ℕ) (w : Receipt r) :
    data L k w = LocalDoubleCut.data g L k w := by
  simp only [data, LocalDoubleCut.data, same_lookup, funext h.digits]
  rfl

theorem routed_eq (h : Agrees g) (L : ℕ) (w : Receipt r) (t : Routing) (a : FourSubspaces.Index) :
    routed L w t a = LocalDoubleCut.routed g L w t a := by
  simp only [routed, LocalDoubleCut.routed, same_pairs, checkIndex, funext h.bits]
  rfl

theorem checked_of_routed {k L : ℕ} (h : Agrees g) (rk : Archive.rankTest r k = true)
    (fits : (2^(r+4) : ℕ)*(4096:ℤ) < SevenProduct.Packed.marker) (bound : conditions r L = true)
    (words : CensusTable.Holds MarkedCutTable.verifiedTest 0 32768)
    (w : Receipt r) (t : Routing) (valid : data L k w = true)
    (rows : ∀ a, routed L w t a = true) :
    PhysicalChartRanks.Checked (Archive.basis r k) := by
  apply checked g rk fits bound words w ((data_eq h L k w).symm.trans valid)
  intro a
  exact row_of_routed g L w t a ((routed_eq h L w t a).symm.trans (rows a))

end Levine.LocalDoubleCut.Fast
