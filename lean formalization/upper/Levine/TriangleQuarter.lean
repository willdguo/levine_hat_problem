import Levine.Triangle
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.FinCases

/-! A first-moment column of an arbitrary physical label event in a
directed quarter. Two coordinates are fixed and the remaining fair
bits are unrestricted before conditioning on the chosen label. -/

namespace Levine.Triangle

open Finset
open scoped BigOperators Classical

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {i j : ι}

private abbrev Rest (i j : ι) := {k : ι // k ≠ i ∧ k ≠ j}

private def assemble (i j : ι) (b c : Bool) (z : Rest i j → Bool) (k : ι) : Bool :=
  if hk : k = i then b else if hk' : k = j then c else z ⟨k,hk,hk'⟩

private def splitCube (hne : i ≠ j) : (ι → Bool) ≃ Bool × Bool × (Rest i j → Bool) where
  toFun x := (x i, x j, fun k => x k)
  invFun z := assemble i j z.1 z.2.1 z.2.2
  left_inv x := by
    funext k
    by_cases hi : k = i <;> by_cases hj : k = j <;> simp_all [assemble]
  right_inv z := by
    rcases z with ⟨b,c,z⟩
    simp only [assemble, dite_true, hne.symm, dite_false, Prod.mk.injEq, true_and]
    funext k
    simp [k.property]

private def coordEquiv (hne : i ≠ j) : (Fin 2 ⊕ Rest i j) ≃ ι where
  toFun
    | .inl h => if h = 0 then i else j
    | .inr h => h.val
  invFun k := if hi : k = i then .inl 0 else if hj : k = j then .inl 1 else .inr ⟨k,hi,hj⟩
  left_inv k := by
    rcases k with h | ⟨k,hi,hj⟩
    · fin_cases h <;> simp [hne.symm]
    · simp [hi, hj]
  right_inv k := by
    by_cases hi : k = i <;> by_cases hj : k = j <;> simp [hi,hj,hne.symm]

private theorem sum_coords (hne : i ≠ j) (A : ι → ℝ) :
    (∑ k, A k) = A i + A j + ∑ k : Rest i j, A k := by
  rw [← (coordEquiv hne).sum_comp A, Fintype.sum_sum_type, Fin.sum_univ_two]
  rfl

/-- An arbitrary event entirely inside the directed quarter (+,-)
has half its total squared first moments bounded by p²(1+log(1/(4p))).
The formula includes the empty event under Lean's real logarithm. -/
theorem physical_quarter_column (hne : i ≠ j) (s : Finset (ι → Bool))
    (fixed : ∀ x ∈ s, x i = true ∧ x j = false) :
    let p := (s.card : ℝ)/Fintype.card (ι → Bool)
    (∑ k, (𝔼 x : ι → Bool, if x ∈ s then sign (x k) else 0)^2)/2 ≤
      p^2*(1+Real.log (1/(4*p))) := by
  dsimp only
  let N : ℝ := Fintype.card (ι → Bool)
  let free : Finset (Rest i j → Bool) := univ.filter fun z => assemble i j true false z ∈ s
  have cN : N = 4 * (Fintype.card (Rest i j → Bool) : ℝ) := by
    have hc := Fintype.card_congr (splitCube hne)
    simp only [Fintype.card_prod, Fintype.card_bool] at hc
    change (Fintype.card (ι → Bool) : ℝ) = _
    exact_mod_cast (show Fintype.card (ι → Bool) = 4 * Fintype.card (Rest i j → Bool) by omega)
  have low (c z) : assemble i j false c z ∉ s := by
    intro h
    simpa [assemble] using (fixed _ h).1
  have high (z) : assemble i j true true z ∉ s := by
    intro h
    simpa [assemble, hne.symm] using (fixed _ h).2
  have sum_event (F : (ι → Bool) → ℝ) :
      (∑ x, if x ∈ s then F x else 0) = ∑ z ∈ free, F (assemble i j true false z) := by
    rw [← (splitCube hne).symm.sum_comp (fun x => if x ∈ s then F x else 0)]
    simp only [Fintype.sum_prod_type, show (Finset.univ : Finset Bool) = {true,false} by decide,
      Finset.sum_insert (by decide : true ∉ ({false} : Finset Bool)), Finset.sum_singleton]
    change (∑ z, if assemble i j true true z ∈ s then _ else _) +
        (∑ z, if assemble i j true false z ∈ s then _ else _) +
        ((∑ z, if assemble i j false true z ∈ s then _ else _) +
          (∑ z, if assemble i j false false z ∈ s then _ else _)) = _
    simp only [high, low, if_false, Finset.sum_const_zero, zero_add, add_zero, free, Finset.sum_filter]
    rfl
  have card : (s.card : ℝ) = free.card := by
    simpa using sum_event (fun _ => 1)
  let p := (s.card : ℝ)/N
  let C (k : ι) := 𝔼 x : ι → Bool, if x ∈ s then sign (x k) else 0
  have col (k : ι) : C k = (∑ z ∈ free, sign (assemble i j true false z k))/N := by
    dsimp only [C]
    rw [Fintype.expect_eq_sum_div_card, sum_event]
  have ci : C i = p := by rw [col]; simp [assemble, sign, p, card]
  have cj : C j = -p := by rw [col]; simp [assemble, hne.symm, sign, p, card, neg_div]
  have cfree (k : Rest i j) : C k = p * (𝔼 z ∈ free, sign (z k)) := by
    rw [col]
    simp only [assemble, k.property.1, k.property.2, dite_false]
    rw [show p = (free.card : ℝ)/N from by simp [p, card]]
    rw [div_mul_eq_mul_div, Finset.card_mul_expect]
  change (∑ k, (C k)^2)/2 ≤ p^2*(1+Real.log (1/(4*p)))
  rw [sum_coords hne, ci, cj]
  simp_rw [cfree]
  rcases free.eq_empty_or_nonempty with he | hs
  · have hp : p = 0 := by simp [p, card, he]
    simp [hp]
  · exact quarter_column_bound free hs p (by dsimp only [p]; rw [card, cN])

end Levine.Triangle
