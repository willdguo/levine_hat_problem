import Levine.FullCutMass
import Levine.RankFiveMass
import Levine.PhysicalChartPredicate

/-! For rank five and quotient mass at least 110, the star bound rules
out physical ranks five through eight. At rank nine, every shortest
representative occurs, so the full-space inequality rules out that last rank. -/

namespace Levine.FullCutCharts

open Anchor CutSpace FiniteGame GraphRelabel QuotientBridge SpaceCensus PhysicalChartRanks RankSeven
open scoped BigOperators

theorem high_total {n : ℕ} {i j : Point → Fin n} {f : Word n → Four →ₗ[Bit] Bit}
    (h : High i j f) : 6*(wordCount n : ℤ) < ∑ x, ∑ v, value i j f x v := by
  rw [Finset.sum_comm]
  exact total_gt_six_of_exteriors _ _ h

theorem five (k : Fin (Archive.count 5)) (selected : RankFiveMass.heavy k.val = true) :
    Checked (Archive.basis 5 k.val) := by
  intro n i j distinct odd image f high
  exfalso
  let W := decode (Archive.basis 5 k.val)
  let p := Module.finrank Bit (LinearMap.range (cutMap i j))
  have rk := Archive.dim_of_rank (Archive.dims5 k.val (Nat.zero_le _) k.isLt)
  have bounds : 5 ≤ p ∧ p ≤ 9 := PhysicalLeaderMass.cut_dimension i j image rk
  have heavy : 110 ≤ mass W := RankFiveMass.lower k selected
  by_cases full : p = 9
  · have upper := FullCutMass.strict_full i j f image rk full (high_total high)
    change 14*mass W < 48*((2^5 : ℕ):ℤ) at upper
    norm_num at upper
    omega
  · have upper := strict_distance i j f distinct odd (high_total high)
    dsimp only at upper
    rw [image, rk] at upper
    change 2*(((2^(p-5):ℕ):ℤ)*mass W+8+max 0 (8*((p:ℤ)+1)-60)) < 7*((2^p:ℕ):ℤ) at upper
    have small : ∀ a : Fin 9, 5 ≤ a.val →
        7*((2^a.val:ℕ):ℤ) ≤ 2*(((2^(a.val-5):ℕ):ℤ)*110+8+max 0 (8*((a.val:ℤ)+1)-60)) := by decide
    have numeric := small ⟨p, by omega⟩ bounds.1
    have mul := mul_le_mul_of_nonneg_left heavy (by positivity : 0 ≤ ((2^(p-5):ℕ):ℤ))
    change 7*((2^p:ℕ):ℤ) ≤ _ at numeric
    linarith only [numeric, upper, mul]

end Levine.FullCutCharts
