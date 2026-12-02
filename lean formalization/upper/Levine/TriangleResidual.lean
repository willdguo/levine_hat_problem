import Levine.TriangleTargetLaw
import Levine.TriangleGain
import Levine.TriangleMasses

/-! The total height of the three conditional mismatch fractions is
four times a weighted sum of independent residual bits. -/

namespace Levine.Triangle

open FiniteGame Finset
open scoped BigOperators Classical

noncomputable def residualWeight {n : ℕ} (ex ey : Fin 3 ↪ Fin n) (g : Strategy n)
    (group : Fin n → Option (Fin 3)) (j : Fin n) :=
  if j∈Set.range ey then 0 else labelMass ex g group j

theorem fraction_as_mismatch {n : ℕ} (ex ey : Fin 3 ↪ Fin n) (g : Strategy n)
    (group : Fin n → Option (Fin 3)) (b : Word n) :
    (∑ i, changedFraction (changedClass ex g group (clearHeads ey b)) i) =
      4*mismatchMass (residualWeight ex ey g group) b := by
  let C := changedClass ex g group (clearHeads ey b)
  let S := rightSet ex g group
  let hit (x : Word n) := if x∈S ∧ clearHeads ey b (g x)=true then (1:ℝ) else 0
  let term (j : Fin n) (x : Word n) :=
    if b j=true ∧ j∉Set.range ey then (if x∈labelEvent ex g group j then (1:ℝ) else 0) else 0
  have byC (x : Word n) : (∑ i : Fin 3, if C x=some i then (1:ℝ) else 0) = hit x := by
    by_cases h : x∈S ∧ clearHeads ey b (g x)=true
    · simp [C,changedClass,hit,S,h]
    · simp [C,changedClass,hit,S,h]
  have byJ (x : Word n) : (∑ j, term j x)=hit x := by
    rw [Finset.sum_eq_single (g x)]
    · by_cases h : g x∈Set.range ey <;> by_cases hs : x∈S <;> cases hb : b (g x) <;>
        simp_all [term,hit,clearHeads,labelEvent,S]
    · intro j _ hj
      simp [term,labelEvent,Ne.symm hj]
    · simp
  have prob (j : Fin n) : (𝔼 x, term j x) =
      if b j=true then residualWeight ex ey g group j else 0 := by
    by_cases h : j∈Set.range ey <;> cases hb : b j <;>
      simp only [term,residualWeight,h,hb, Bool.false_eq_true, not_true_eq_false, not_false_eq_true,
        false_and, true_and, if_false, if_true] <;> simp [labelMass,Fintype.expect_eq_sum_div_card,wordCount]
  change (∑ i, 4*(𝔼 x : Word n, if C x=some i then (1:ℝ) else 0)) =
      4*(∑ j, if b j then residualWeight ex ey g group j else 0)
  rw [← Finset.mul_sum, ← Finset.expect_sum_comm]
  simp_rw [byC, ← byJ, Finset.expect_sum_comm, prob]

theorem departure_fraction {n : ℕ} (ex ey : Fin 3 ↪ Fin n) (g : Strategy n)
    (group : Fin n → Option (Fin 3)) (groups : ∀ i, group (ey i)=some i) :
    let err := ((univ : Finset (Word n)).filter fun x =>
      ¬mono (headWord ex x) ∧ g x ≠ ey (forward (headWord ex x))).card
    (err:ℝ)/wordCount n = ((wrongSet ex g group).card:ℝ)/wordCount n +
      ∑ j, residualWeight ex ey g group j := by
  have H := compressed_mismatch_mass ex ey g group id (fun _ => rfl) groups
  dsimp only [id_eq] at H
  rw [Finset.sum_filter] at H
  refine H.trans ?_
  congr 1
  apply Finset.sum_congr rfl
  intro j _
  by_cases hr : j∈Set.range ey
  · obtain ⟨i,rfl⟩ := hr
    simp [residualWeight,groups]
  · cases hg : group j with
    | none =>
      have E : labelEvent ex g group j=∅ := by
        apply Finset.eq_empty_iff_forall_notMem.mpr
        intro x hx
        obtain ⟨⟨_,hx'⟩,hj⟩ := (show ((¬mono (headWord ex x) ∧ group (g x)=some (forward (headWord ex x))) ∧ g x=j)
          by simpa [labelEvent,rightSet] using hx)
        simp [hj,hg] at hx'
      simp [hr,residualWeight,labelMass,E]
    | some i =>
      have hj : j≠ey i := fun h => hr ⟨i,h.symm⟩
      simp [hr,hj,residualWeight]

end Levine.Triangle
