import Levine.Triangle
import Levine.TriangleMargins

/-! Effect of restoring mismatched selectors on the physical score
contrasts and on the positive response gains. -/

namespace Levine.Triangle

open FiniteGame Finset
open scoped BigOperators Classical

noncomputable def signChanges {n : ℕ} (g h : Strategy n) (y : Word n) :=
  (univ.filter fun x : Word n => y (g x) ≠ y (h x)).card

/-- A changed selected sign perturbs any contrast by at most four.
This bound uses the actual signs read by the selectors at this y. -/
theorem contrast_perturbation {n : ℕ} (g h : Strategy n) (y : Word n) (i k : Fin n) :
    score g y i-score g y k ≤ score h y i-score h y k+4*(signChanges g h y:ℤ) := by
  have point (x : Word n) :
      signed (x i)*signed (y (g x))-signed (x k)*signed (y (g x)) ≤
      signed (x i)*signed (y (h x))-signed (x k)*signed (y (h x))+
      4*(if y (g x) ≠ y (h x) then (1:ℤ) else 0) := by
    cases x i <;> cases x k <;> cases y (g x) <;> cases y (h x) <;> decide
  have H := Finset.sum_le_sum (s := (univ : Finset (Word n))) (fun x _ => point x)
  simpa only [score, signChanges, Finset.sum_sub_distrib, Finset.sum_add_distrib, ← Finset.mul_sum,
    Finset.sum_boole] using H

/-- Under the 1/8 mismatch budget another head cannot improve on
the canonical winner. Only an index outside the triangle can improve. -/
theorem no_other_head_gain {n : ℕ} (ex ey : Fin 3 ↪ Fin n) (g g₀ : Strategy n)
    (reverse : Bool) (hg : ∀ x, ¬ mono (headWord ex x) → g₀ x = ey (transition reverse (headWord ex x)))
    (y : Word n) (hy : ¬ mono (headWord ey y)) (budget : 8*signChanges g g₀ y ≤ Fintype.card (Word n)) :
    ∀ i : Fin 3, score g y (ex i) ≤ score g y (ex (transition (!reverse) (headWord ey y))) := by
  intro i
  let win := transition (!reverse) (headWord ey y)
  by_cases h : i=win
  · rw [h]
  · have base := (physical_response_margins ex ey g₀ reverse hg y hy).1 i h
    have cost := contrast_perturbation g g₀ y (ex i) (ex win)
    have price : (8:ℤ)*(signChanges g g₀ y:ℤ) ≤ Fintype.card (Word n) := by exact_mod_cast budget
    change score g y (ex i) ≤ score g y (ex win)
    change _ ≤ 2*(score g₀ y (ex win)-_) at base
    linarith

/-- The increment of a positive part is increasing in the original
advantage and bounded by its chord in the additional perturbation. -/
theorem positive_gain_chord {v A c C : ℝ} (hv : v ≤ A) (hc : 0 ≤ c) (hC : c ≤ C) :
    C*(max (v+c) 0-max v 0) ≤ c*(max (A+C) 0-max A 0) := by
  have hC₀ := hc.trans hC
  have mono : max (v+c) 0-max v 0 ≤ max (A+c) 0-max A 0 := by
    simp only [max_def]
    split_ifs <;> linarith
  apply (mul_le_mul_of_nonneg_left mono hC₀).trans
  by_cases ha : 0 ≤ A
  · rw [max_eq_left ha, max_eq_left (by linarith), max_eq_left (by linarith)]
    nlinarith
  · rw [max_eq_right (le_of_not_ge ha)]
    by_cases h : 0 ≤ A+c
    · rw [max_eq_left h, max_eq_left (by linarith)]
      nlinarith [mul_nonpos_of_nonpos_of_nonneg (le_of_not_ge ha) (sub_nonneg.mpr hC)]
    · rw [max_eq_right (le_of_not_ge h)]
      simp only [sub_zero, mul_zero]
      exact mul_nonneg hc (le_max_right _ _)

/-- At most half the target sign patterns mismatch on a wrong
selection. The expected extra response gain is at most half of the
change between the two endpoint hinges. -/
theorem mean_extra_gain {Ω : Type*} [Fintype Ω] [Nonempty Ω] (v c : Ω → ℝ)
    {A C : ℝ} (hv : ∀ z, v z ≤ A) (hc : ∀ z, 0 ≤ c z) (hC : ∀ z, c z ≤ C)
    (hm : (𝔼 z, c z) ≤ C/2) :
    (𝔼 z : Ω, (max (v z+c z) 0-max (v z) 0)) ≤ (max (A+C) 0-max A 0)/2 := by
  have C₀ := (hc (Classical.arbitrary Ω)).trans (hC _)
  rcases eq_or_lt_of_le C₀ with heq | hpos
  · have h (z : Ω) : c z = 0 := le_antisymm ((hC z).trans heq.ge) (hc z)
    simp [h, ← heq]
  · let J := max (A+C) 0-max A 0
    have J₀ : 0 ≤ J := sub_nonneg.mpr (max_le_max_right _ (by linarith))
    have H := Finset.expect_le_expect (s := (univ : Finset Ω))
      (fun z _ => positive_gain_chord (hv z) (hc z) (hC z))
    rw [← Finset.mul_expect, ← Finset.expect_mul] at H
    have M := mul_le_mul_of_nonneg_right hm J₀
    change C*(𝔼 z : Ω, (max (v z+c z) 0-max (v z) 0)) ≤ (𝔼 z,c z)*J at H
    apply le_of_mul_le_mul_left _ hpos
    linarith

end Levine.Triangle
