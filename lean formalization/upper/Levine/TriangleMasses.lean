import Levine.TriangleLoss

/-! Accounting for the original physical input law and for the
unilateral loss after labels in each class have been identified. -/

namespace Levine.Triangle

open FiniteGame Finset
open scoped BigOperators Classical

private theorem correct_count {n : ℕ} (ex : Fin 3 ↪ Fin n) (g : Strategy n) (group : Fin n → Option (Fin 3)) :
    (∑ j, (labelEvent ex g group j).card) = (rightSet ex g group).card := by
  simp only [labelEvent, Finset.card_filter]
  rw [Finset.sum_comm]
  simp

/-- The correct labels and the wrong-label set partition all six
mixed words. Their unconditional masses therefore sum to 3/4. -/
theorem total_correct_mass {n : ℕ} (ex : Fin 3 ↪ Fin n) (g : Strategy n) (group : Fin n → Option (Fin 3)) :
    (∑ j, labelMass ex g group j)+((wrongSet ex g group).card:ℝ)/wordCount n = 3/4 := by
  let S := univ.filter fun x : Word n => mono (headWord ex x)
  have Hmono : 4*(S.card:ℤ) = Fintype.card (Word n) := by simpa [S, Finset.sum_boole] using sum_mono_card ex
  have part (x : Word n) :
      (if x ∈ rightSet ex g group then (1:ℕ) else 0) + (if x ∈ wrongSet ex g group then 1 else 0) +
        (if x ∈ S then 1 else 0) = 1 := by
    by_cases hm : mono (headWord ex x) <;> by_cases h : group (g x)=some (forward (headWord ex x))
    all_goals simp [S, rightSet, wrongSet, hm, h]
  have H := Finset.sum_congr (s₁ := (univ : Finset (Word n))) rfl (fun x _ => part x)
  simp only [Finset.sum_add_distrib, Finset.sum_boole, Finset.filter_mem_eq_inter, Finset.univ_inter,
    Finset.sum_const, Finset.card_univ, smul_eq_mul, mul_one] at H
  have E : ((rightSet ex g group).card:ℝ)+((wrongSet ex g group).card:ℝ)+(S.card:ℝ) = wordCount n := by
    exact_mod_cast H
  have M : 4*(S.card:ℝ) = wordCount n := by exact_mod_cast Hmono
  have right : (∑ j, ((labelEvent ex g group j).card:ℝ)) = (rightSet ex g group).card := by
    exact_mod_cast correct_count ex g group
  simp only [labelMass, ← Finset.sum_div, right, ← add_div]
  apply (div_eq_iff (wordCount_pos n).ne').mpr
  linarith

/-- After compression the mixed errors consist precisely of wrong
old classes and correct-class labels whose representative remained
different. Both measures use all original input words. -/
theorem compressed_mismatch_mass {n : ℕ} (ex ey : Fin 3 ↪ Fin n) (g : Strategy n)
    (group : Fin n → Option (Fin 3)) (rep : Fin n → Fin n)
    (preserve : ∀ j, group (rep j)=group j) (heads : ∀ i, group (ey i)=some i) :
    let residual := (univ : Finset (Fin n)).filter fun j =>
      ∃ i : Fin 3, group j=some i ∧ rep j ≠ ey i
    let errors := (univ : Finset (Word n)).filter fun x =>
      ¬ mono (headWord ex x) ∧ rep (g x) ≠ ey (forward (headWord ex x))
    (errors.card:ℝ)/wordCount n =
      ((wrongSet ex g group).card:ℝ)/wordCount n + ∑ j ∈ residual, labelMass ex g group j := by
  let residual := (univ : Finset (Fin n)).filter fun j =>
    ∃ i : Fin 3, group j=some i ∧ rep j ≠ ey i
  let errors := (univ : Finset (Word n)).filter fun x =>
    ¬ mono (headWord ex x) ∧ rep (g x) ≠ ey (forward (headWord ex x))
  have part (x : Word n) : (if x ∈ errors then (1:ℕ) else 0) =
      (if x ∈ wrongSet ex g group then 1 else 0) +
      ∑ j ∈ residual, if x ∈ labelEvent ex g group j then 1 else 0 := by
    have event (j : Fin n) : (x ∈ labelEvent ex g group j) ↔
        x ∈ rightSet ex g group ∧ g x=j := by simp [labelEvent]
    simp_rw [event]
    by_cases hm : mono (headWord ex x)
    · simp [hm, errors, rightSet, wrongSet]
    · by_cases good : group (g x)=some (forward (headWord ex x))
      · have R : (g x∈residual) ↔ rep (g x)≠ey (forward (headWord ex x)) := by
          simp [residual, good]
        simp [errors, hm, rightSet, wrongSet, good, R]
      · have mismatch : rep (g x)≠ey (forward (headWord ex x)) := by
          intro h
          exact good ((preserve (g x)).symm.trans ((congrArg group h).trans (heads _)))
        simp [errors, hm, good, rightSet, wrongSet, mismatch]
  have H := Finset.sum_congr (s₁ := (univ : Finset (Word n))) rfl (fun x _ => part x)
  rw [Finset.sum_add_distrib, Finset.sum_comm] at H
  simp only [Finset.sum_boole, Finset.filter_mem_eq_inter, Finset.univ_inter] at H
  change (errors.card:ℝ)/_ = _ + ∑ j ∈ residual, labelMass ex g group j
  simp only [labelMass, ← Finset.sum_div, ← add_div]
  congr 1
  exact_mod_cast H

end Levine.Triangle
