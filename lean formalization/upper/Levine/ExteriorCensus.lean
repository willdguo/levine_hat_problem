import Levine.PhysicalRemainder
import Levine.RankThreeHyperplanePrices
import Levine.RankThreeHyperplaneLinearPrices
import Levine.RankFourHyperplanePrices
import Levine.RankFourHyperplaneLinearPrices

/-! Each exterior certificate supplies nonnegative integer weights and an
upper score at every cut. Its table covers every possible defining normal
of a high physical graph. This reduces the graph hypothesis for arbitrary
ambient dimensions and scoring rules. -/
namespace Levine.ExteriorCensus

open SpaceCensus PhysicalChartRanks

def paid (r k : ℕ) : Bool :=
  match r with
  | 3 => (RankThreeHyperplanePrices.selected k && RankThreeHyperplanePrices.test k) ||
      (RankThreeHyperplaneLinearPrices.selected k && RankThreeHyperplaneLinearPrices.test k)
  | 4 => (RankFourHyperplanePrices.selected k && RankFourHyperplanePrices.test k) ||
      (RankFourHyperplaneLinearPrices.selected k && RankFourHyperplaneLinearPrices.test k)
  | _ => false

def remaining (r k : ℕ) := PhysicalRemainder.remaining r k && !paid r k

def Required : Prop := ∀ r, 3 ≤ r → r ≤ 7 → ∀ k : Fin (Archive.count r),
  remaining r k.val = true → Checked (Archive.basis r k.val)

theorem physical (rest : Required) : PhysicalRemainder.Required := by
  intro r lo hi k old
  cases h : paid r k.val with
  | false => exact rest r lo hi k (by simp [remaining, old, h])
  | true =>
    by_cases three : r = 3
    · subst r
      simp only [paid, Bool.or_eq_true, Bool.and_eq_true] at h
      rcases h with ⟨sel, ok⟩ | ⟨sel, ok⟩
      · exact RankThreeHyperplanePrices.checked_of_test k sel ok
      · exact RankThreeHyperplaneLinearPrices.checked_of_test k sel ok
    by_cases four : r = 4
    · subst r
      simp only [paid, Bool.or_eq_true, Bool.and_eq_true] at h
      rcases h with ⟨sel, ok⟩ | ⟨sel, ok⟩
      · exact RankFourHyperplanePrices.checked_of_test k sel ok
      · exact RankFourHyperplaneLinearPrices.checked_of_test k sel ok
    simp [paid, three, four] at h

end Levine.ExteriorCensus
