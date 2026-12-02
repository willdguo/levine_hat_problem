import Levine.TriangleCosts
import Levine.TriangleMargins
import Levine.Sharp

/-! Charging wrong mixed inputs for a canonical reference selector and
putting the two ordinary merged games under the unrestricted envelope. -/

namespace Levine.Triangle

open FiniteGame Finset
open scoped BigOperators Classical

private theorem corr_swap {n : ℕ} (f g : Strategy n) :
    corrNumerator f g = ∑ x, score f x (g x) := by
  unfold corrNumerator score
  rw [Finset.sum_comm]
  simp only [mul_comm]

/-- Every mixed input on which the compressed selector departs from the
canonical representative decreases its payoff against the canonical
opposite selector by at least 1/4. -/
theorem unilateral_loss {n : ℕ} (ex ey : Fin 3 ↪ Fin n) (f g₀ g : Strategy n)
    (hf : ∀ y, ¬ mono (headWord ey y) → f y = ex (backward (headWord ey y)))
    (hg : ∀ x, ¬ mono (headWord ex x) → g₀ x = ey (forward (headWord ex x)))
    (hm : ∀ x, mono (headWord ex x) → g₀ x=g x) :
    (Fintype.card (Word n):ℤ)*
      ((univ.filter fun x : Word n => ¬ mono (headWord ex x) ∧ g x ≠ g₀ x).card:ℤ) ≤
      4 * (corrNumerator f g₀-corrNumerator f g) := by
  let N : ℤ := Fintype.card (Word n)
  have p (x : Word n) : N*(if ¬ mono (headWord ex x) ∧ g x ≠ g₀ x then (1:ℤ) else 0) ≤
      4*(score f x (g₀ x)-score f x (g x)) := by
    by_cases h : mono (headWord ex x)
    · simp [hm x h,h]
    · by_cases hh : g x=g₀ x
      · simp [hh]
      · have sep := physical_response_margins ey ex f true hf x h
        simp only [Bool.not_true, transition, Bool.false_eq_true, ↓reduceIte] at sep
        rw [if_pos ⟨h,hh⟩, mul_one, hg x h]
        by_cases k : g x ∈ Set.range ey
        · obtain ⟨i,hi⟩ := k
          have ni : i ≠ forward (headWord ex x) := by
            intro e
            exact hh (hi.symm.trans ((congrArg ey e).trans (hg x h).symm))
          have s := sep.1 i ni
          rw [← hi]
          dsimp only [N]
          have nn : (0:ℤ) ≤ Fintype.card (Word n) := by positivity
          linarith
        · exact sep.2 _ k
  have H := Finset.sum_le_sum (s := (univ : Finset (Word n))) (fun x _ => p x)
  rw [← Finset.mul_sum, ← Finset.mul_sum, Finset.sum_sub_distrib, Finset.sum_boole] at H
  simpa only [← corr_swap] using H

theorem corr_le_envelope {n : ℕ} (hn : 0<n) (f g : Strategy n) :
    (corrNumerator f g:ℝ)/(wordCount n:ℝ)^2 ≤ upperEnvelope := by
  apply le_trans _ (bestValue_le_upperEnvelope hn g)
  unfold bestValue
  apply div_le_div_of_nonneg_right _ (sq_nonneg _)
  exact_mod_cast corrNumerator_le_bestResponse hn f g

/-- The ordinary correlation left on both monochromes is bounded by U,
so the reference bound and the unilateral loss hold simultaneously. -/
theorem reference_minus_loss {n : ℕ} (hn : 0<n) (ex ey : Fin 3 ↪ Fin n) (f g₀ g : Strategy n)
    (hf : ∀ y, ¬ mono (headWord ey y) → f y = ex (backward (headWord ey y)))
    (hg : ∀ x, ¬ mono (headWord ex x) → g₀ x = ey (forward (headWord ex x)))
    (hm : ∀ x, mono (headWord ex x) → g₀ x=g x) :
    (corrNumerator f g:ℝ)/(wordCount n:ℝ)^2 ≤ 3/8+upperEnvelope/16-
      ((univ.filter fun x : Word n => ¬ mono (headWord ex x) ∧ g x ≠ g₀ x).card:ℝ)/(4*wordCount n) := by
  let N : ℝ := wordCount n
  let E : ℝ := (univ.filter fun x : Word n => ¬ mono (headWord ex x) ∧ g x ≠ g₀ x).card
  let f' (y : Word n) := retractIndex ex (f (collapse ey y))
  let g' (x : Word n) := retractIndex ey (g₀ (collapse ex x))
  have base : 16*(corrNumerator f g₀:ℝ) = 6*N^2+(corrNumerator f' g':ℝ) := by
    dsimp only [N,wordCount,f',g']
    exact_mod_cast reference_correlation ex ey f g₀ hf hg
  have loss : N*E ≤ 4*((corrNumerator f g₀:ℝ)-(corrNumerator f g:ℝ)) := by
    dsimp only [N,wordCount,E]
    exact_mod_cast unilateral_loss ex ey f g₀ g hf hg hm
  have hN : 0<N := wordCount_pos n
  have env := (div_le_iff₀ (sq_pos_of_pos hN)).mp (corr_le_envelope hn f' g')
  change _ ≤ 3/8+upperEnvelope/16-E/(4*N)
  apply (div_le_iff₀ (sq_pos_of_pos hN)).mpr
  have id : (3/8+upperEnvelope/16-E/(4*N))*N^2 =
      3*N^2/8 + upperEnvelope*N^2/16 - N*E/4 := by field_simp
  rw [id]
  linarith

theorem spectral_envelope {n : ℕ} (hn : 0<n) (ex : Fin 3 ↪ Fin n) (g : Strategy n)
    (group : Fin n → Option (Fin 3)) :
    bestValue hn g ≤
      Real.sqrt (∑ j, labelMass ex g group j * unitCost (labelMass ex g group j)) +
        ((wrongSet ex g group).card:ℝ)/wordCount n + upperEnvelope/4 := by
  let f := bestResponse hn g
  have he := corr_le_envelope hn (fun y => retractIndex ex (f y)) (fun x => g (collapse ex x))
  have h := physical_spectral_bound ex f g group
  rw [mul_comm 4, ← div_div] at h
  change (corrNumerator f g:ℝ)/(wordCount n:ℝ)^2 ≤ _
  linarith

end Levine.Triangle
