import Levine.Game
import Levine.CyclicLowerPrefix

/-! The finite cyclic witnesses yield measurable infinite strategies
arbitrarily close to the target value. No upper-bound assumption is used. -/

namespace Levine.CyclicLower

open Levine.FiniteGame

private theorem prefixFinset (q : ℕ) :
    (prefixPairs q).toFinset = (Finset.univ : Finset (Word (3*q+1) × Word (3*q+1))) := by
  classical
  ext ⟨x, y⟩
  simp [mem_prefixPairs]

private theorem prefixLength (q : ℕ) :
    (prefixPairs q).length = Fintype.card (Word (3*q+1)) ^ 2 := by
  classical
  rw [← List.toFinset_card_of_nodup (prefixPairs_nodup q), prefixFinset,
    Finset.card_univ, Fintype.card_prod, sq]

private theorem prefixWinningCount (q : ℕ) :
    finiteWinCount (cyclicRule true q) (cyclicRule false q) (prefixPairs q) =
      (winningCount (cyclicRule true q) (cyclicRule false q) : ℤ) := by
  classical
  unfold finiteWinCount winningCount
  rw [← prefixFinset q, ← Finset.sum_boole, List.sum_toFinset _ (prefixPairs_nodup q)]
  simp only [finiteWin, Bool.and_eq_true]

theorem measurable_arbitrarily_close {ε : ℝ} (hε : 0 < ε) :
    ∃ f g : Levine.Rule, Measurable f ∧ Measurable g ∧ 7 / 20 - ε < winProbability f g := by
  obtain ⟨q, hq⟩ := exists_nat_gt (1 / (10 * ε))
  let f := cyclicRule true q
  let g := cyclicRule false q
  refine ⟨liftFiniteStrategy f, liftFiniteStrategy g,
    measurable_liftFiniteStrategy f, measurable_liftFiniteStrategy g, ?_⟩
  rw [winProbability_liftFiniteStrategy]
  have hden : 0 < (Fintype.card (Word (3*q+1)) : ℝ)^2 :=
    sq_pos_of_pos (by exact_mod_cast Fintype.card_pos)
  have hqε : 1 < (q : ℝ) * (10 * ε) := (div_lt_iff₀ (by positivity)).1 hq
  have hnat := cyclicPrefix_arbitraryAccuracy q
  rw [prefixLength, prefixWinningCount] at hnat
  have hc : 7 * (q : ℝ) * (Fintype.card (Word (3*q+1)) : ℝ)^2 <
      20 * q * (winningCount f g : ℝ) + 2 * (Fintype.card (Word (3*q+1)) : ℝ)^2 := by
    exact_mod_cast hnat
  have ha := mul_lt_mul_of_pos_right hqε hden
  apply (lt_div_iff₀ hden).2
  apply lt_of_mul_lt_mul_left _ (show 0 ≤ 20 * (q : ℝ) by positivity)
  nlinarith only [ha, hc]

end Levine.CyclicLower

#print axioms Levine.winProbability_liftFiniteStrategy
#print axioms Levine.CyclicLower.measurable_arbitrarily_close
