import Levine.TriangleBudget
import Levine.TriangleQuarter
import Levine.TriangleSpectral

/-! Spectral estimate for the correct-label events of a physical
triangle prescription. The labels in one class need not agree on
the other input hats. -/

namespace Levine.Triangle

open FiniteGame Finset
open scoped BigOperators Classical

private def nextHead (i : Fin 3) : Fin 3 := if i=0 then 1 else if i=1 then 2 else 0

private theorem directed_fixed :
    ∀ (p : Word 3), ¬ mono p → p (forward p) = true ∧ p (nextHead (forward p)) = false := by decide

noncomputable def rightSet {n : ℕ} (ex : Fin 3 ↪ Fin n) (g : Strategy n)
    (group : Fin n → Option (Fin 3)) : Finset (Word n) :=
  univ.filter fun x => ¬ mono (headWord ex x) ∧ group (g x) = some (forward (headWord ex x))

noncomputable def wrongSet {n : ℕ} (ex : Fin 3 ↪ Fin n) (g : Strategy n)
    (group : Fin n → Option (Fin 3)) : Finset (Word n) :=
  univ.filter fun x => ¬ mono (headWord ex x) ∧ group (g x) ≠ some (forward (headWord ex x))

noncomputable def labelEvent {n : ℕ} (ex : Fin 3 ↪ Fin n) (g : Strategy n)
    (group : Fin n → Option (Fin 3)) (j : Fin n) :=
  (rightSet ex g group).filter fun x => g x = j

noncomputable def labelMass {n : ℕ} (ex : Fin 3 ↪ Fin n) (g : Strategy n)
    (group : Fin n → Option (Fin 3)) (j : Fin n) : ℝ :=
  ((labelEvent ex g group j).card : ℝ)/wordCount n

private theorem label_energy {n : ℕ} (ex : Fin 3 ↪ Fin n) (g : Strategy n)
    (group : Fin n → Option (Fin 3)) (j : Fin n) :
    let p := labelMass ex g group j
    (∑ k, (column (rightSet ex g group) g k j)^2)/2 ≤ p * unitCost p := by
  let S := labelEvent ex g group j
  let p := labelMass ex g group j
  have eq (k : Fin n) : column (rightSet ex g group) g k j =
      𝔼 x : Word n, if x ∈ S then sign (x k) else 0 := by
    simp [S, labelEvent, column]
  suffices (∑ k, (𝔼 x : Word n, if x ∈ S then sign (x k) else 0)^2)/2 ≤
      p^2 * (1+Real.log (1/(4*p))) by
    simp_rw [eq]
    dsimp only [p] at this
    simpa only [unitCost, sq, mul_assoc] using this
  cases hg : group j with
  | none =>
    have empty : S = ∅ := by
      apply Finset.eq_empty_iff_forall_notMem.mpr
      intro x hx
      simp only [S, labelEvent, rightSet, mem_filter, mem_univ, true_and] at hx
      obtain ⟨⟨_,hc⟩,hx⟩ := hx
      simp [hx,hg] at hc
    have hp : p=0 := by change (S.card : ℝ)/_ = _; simp [empty]
    simp [empty, hp]
  | some i =>
    have distinct : ex i ≠ ex (nextHead i) := ex.injective.ne ((by decide : ∀ i, i ≠ nextHead i) i)
    apply physical_quarter_column distinct S
    intro x hx
    simp only [S, labelEvent, rightSet, mem_filter, mem_univ, true_and] at hx
    obtain ⟨⟨hm,hc⟩,hx⟩ := hx
    have hi : i = forward (headWord ex x) := by simpa [hx,hg] using hc
    rw [hi]
    exact directed_fixed (headWord ex x) hm

/-- The physical spectral alternative: all correct columns together
cost the square root of their total entropy bound, every wrong word
costs at most one, and the quarter is an ordinary conditional game. -/
theorem physical_spectral_bound {n : ℕ} (ex : Fin 3 ↪ Fin n) (f g : Strategy n)
    (group : Fin n → Option (Fin 3)) :
    (corrNumerator f g : ℝ)/(wordCount n : ℝ)^2 ≤
      Real.sqrt (∑ j, labelMass ex g group j * unitCost (labelMass ex g group j)) +
      ((wrongSet ex g group).card : ℝ)/wordCount n +
      (corrNumerator (fun y => retractIndex ex (f y)) (fun x => g (collapse ex x)) : ℝ) /
        (4*(wordCount n : ℝ)^2) := by
  have cover (x : Word n) : (x ∈ rightSet ex g group ∨ x ∈ wrongSet ex g group) ↔
      ¬ mono (headWord ex x) := by
    by_cases h : group (g x) = some (forward (headWord ex x)) <;> simp [rightSet, wrongSet, h]
  have dis : Disjoint (rightSet ex g group) (wrongSet ex g group) := by
    apply Finset.disjoint_left.mpr
    intro x hr hw
    simp only [rightSet, wrongSet, mem_filter, mem_univ, true_and] at hr hw
    exact hw.2 hr.2
  have Hb := spectral_alternative ex f g _ _ cover dis
  have He := Finset.sum_le_sum (s := (univ : Finset (Fin n))) (fun j _ => label_energy ex g group j)
  rw [← Finset.sum_div, Finset.sum_comm] at He
  have H := Real.sqrt_le_sqrt He
  linarith

end Levine.Triangle
