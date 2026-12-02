import Levine.FiveHatBinRelabel

/-! A graph presentation can reverse every input hat. This multiplies all
coordinate scores by −1 and therefore preserves their half-range. -/

namespace Levine.FiveHats.Flips

open Anchor FiniteGame Finset HiddenSigns
open scoped BigOperators Classical

def reverseInput {n : ℕ} (g : Strategy n) : Strategy n := fun x => g (flip x)

theorem reverse_score {n : ℕ} (g : Strategy n) (y : Word n) (i : Fin n) :
    score (reverseInput g) y i = -score g y i := by
  have h := sum_flip (fun x : Word n => signed (x i) * signed (y (g (flip x))))
  simp only [flip_twice] at h
  simpa only [score, reverseInput, FiniteGame.flip, signed_not, neg_mul, Finset.sum_neg_distrib] using h.symm

private theorem reverse_max {n : ℕ} (hn : 0 < n) (g : Strategy n) (y : Word n) :
    maxScore hn (reverseInput g) y = maxScore hn g (flip y) := by
  apply le_antisymm
  · change score (reverseInput g) y _ ≤ _
    rw [reverse_score, ← score_flip]
    exact score_le_maxScore _ _ _ _
  · change score g (flip y) _ ≤ _
    rw [score_flip, ← reverse_score]
    exact score_le_maxScore _ _ _ _

theorem reverse_halfRange {n : ℕ} (hn : 0 < n) (g : Strategy n) (y : Observations n) :
    halfRange hn (reverseInput g) y = halfRange hn g y := by
  simp only [halfRange, minScore_eq_neg_maxScore_flip, reverse_max, flip_twice, sub_neg_eq_add]
  rw [add_comm (maxScore hn g (flip (physicalWord n y)))]

def chartStrategy {n : ℕ} (r : Bool) (g : Strategy n) : Strategy n := if r then reverseInput g else g

theorem chart_halfRange {n : ℕ} (hn : 0 < n) (r : Bool) (g : Strategy n) (y : Observations n) :
    halfRange hn (chartStrategy r g) y = halfRange hn g y := by
  cases r <;> simp [chartStrategy, reverse_halfRange]

/-- A single physical partition works across all high seeds, while
its active cells, their signs, and the global input orientation may
change with the chart. The local score may involve every hidden hat. -/
theorem physical_upper_of_oriented_slices {n : ℕ} {B O : Type*} [Fintype B] [Fintype O]
    (hn : 0 < n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n) (label : Fin n → B)
    (localBounds : ∀ y, 16/5 < exterior (halfRange hn g) T y → ∃ b : B ≃ Head ⊕ O,
      ∀ t rest, ∃ (twist : Head → Bit) (r : Bool) (m : ℕ) (e : Hat m ≃ Fin n) (f : Distinct.Rule m),
        (∀ x h, (f x h).2 = modeAt (fun i => b (label i))
          ((y+T t)+binShift (fun i => b (label i)) (twist,0)) rest (chartStrategy r g (inputs e (x,h)))) ∧
        Distinct.actualMeanHalfRange f ≤ 2/5) : bestValue hn g ≤ 2/5 := by
  have hh := exterior_from_relabelled_slices (halfRange hn g) T label (fun y hy => by
    obtain ⟨b,hs⟩ := localBounds y hy
    refine ⟨b,fun t rest => ?_⟩
    obtain ⟨tw,r,m,e,f,hm,hu⟩ := hs t rest
    rw [shift_reference_signs (halfRange hn g) _ _ _ tw]
    have hp := physical_slice hn e (chartStrategy r g) _ _ rest f hm
    simp only [chart_halfRange] at hp
    have hr : (Distinct.actualMeanHalfRange f : ℝ) ≤ 2/5 := by
      calc
        _ ≤ ((2/5 : ℚ) : ℝ) := Rat.cast_le.mpr hu
        _ = _ := by norm_num
    exact hp.trans (mul_le_mul_of_nonneg_left hr (by norm_num)))
  rw [sum_physical_exterior, observation_count] at hh
  have hh' := le_of_mul_le_mul_left hh (wordCount_pos n)
  linarith

end Levine.FiveHats.Flips
