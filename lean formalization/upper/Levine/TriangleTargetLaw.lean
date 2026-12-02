import Levine.TriangleResponse

/-! Exposing the three representative signs and all other sign ratios
preserves the complete fair output law. -/

namespace Levine.Triangle

open FiniteGame Finset
open scoped BigOperators Classical

noncomputable def clearHeads {n : ℕ} (ey : Fin 3 ↪ Fin n) (b : Word n) (j : Fin n) :=
  if j∈Set.range ey then false else b j

@[simp] theorem clearHeads_at {n : ℕ} (ey : Fin 3 ↪ Fin n) (b : Word n) (i : Fin 3) :
    clearHeads ey b (ey i)=false := by simp [clearHeads]

private noncomputable def recolor {n : ℕ} (ey : Fin 3 ↪ Fin n) (group : Fin n → Option (Fin 3))
    (b : Word n) (j : Fin n) : Bool :=
  if j∈Set.range ey then b j else match group j with
    | none => b j
    | some i => if b j then !b (ey i) else b (ey i)

private noncomputable def recolorEquiv {n : ℕ} (ey : Fin 3 ↪ Fin n) (group : Fin n → Option (Fin 3)) :
    Word n ≃ Word n :=
  let inv (b : Word n) : recolor ey group (recolor ey group b)=b := by
    funext j
    by_cases h : j∈Set.range ey
    · simp [recolor,h]
    · cases hg : group j with
      | none => simp [recolor,h,hg]
      | some i => cases hb : b j <;> cases hr : b (ey i) <;> simp [recolor,h,hg,hb,hr]
  ⟨recolor ey group, recolor ey group, inv, inv⟩

private theorem entire_heads_sum {n : ℕ} (ey : Fin 3 ↪ Fin n) (F : Word n → ℝ) :
    (∑ b, F b) = ∑ t : Word 3, ∑ b : {x : Word n // headWord ey x=t}, F b.val := by
  simpa only [Fintype.sum_sigma] using ((Equiv.sigmaFiberEquiv (headWord ey)).sum_comp F).symm

private theorem replaced_heads_mean {n : ℕ} (ey : Fin 3 ↪ Fin n) (F : Word n → ℝ) :
    (𝔼 b : Word n, 𝔼 z : Word 3, F (writeHeads ey z b)) = 𝔼 b, F b := by
  let K (t : Word 3) := ∑ b : {x : Word n // headWord ey x=t}, F b.val
  have h (t z : Word 3) : (∑ b : {x : Word n // headWord ey x=t}, F (writeHeads ey z b)) = K z :=
    (fiberEquiv ey t z).sum_comp (fun b => F b.val)
  have slice (z : Word 3) : (∑ b, F (writeHeads ey z b)) = 8*K z := by
    rw [entire_heads_sum ey (fun b => F (writeHeads ey z b))]
    simp only [h, Finset.sum_const, Finset.card_univ, show Fintype.card (Word 3)=8 by simp [Word],
      nsmul_eq_mul, Nat.cast_ofNat]
  rw [Finset.expect_comm]
  simp only [Fintype.expect_eq_sum_div_card,slice,← Finset.sum_div,← Finset.mul_sum,
    show Fintype.card (Word 3)=8 by simp [Word],Nat.cast_ofNat]
  rw [entire_heads_sum ey F]
  change (8*(∑ z, K z)/_)/8=(∑ z, K z)/_
  ring

/-- The vector built from independent base bits and three independent
target bits is a uniformly distributed word on every output coordinate. -/
theorem target_law {n : ℕ} (ey : Fin 3 ↪ Fin n) (group : Fin n → Option (Fin 3))
    (groups : ∀ i, group (ey i)=some i) (F : Word n → ℝ) :
    (𝔼 b : Word n, 𝔼 z : Word 3, F (targetWord group (clearHeads ey b) z)) = 𝔼 y, F y := by
  have eq (b : Word n) (z : Word 3) : targetWord group (clearHeads ey b) z =
      recolor ey group (writeHeads ey z b) := by
    funext j
    by_cases hj : j∈Set.range ey
    · obtain ⟨i,rfl⟩ := hj
      simp [targetWord,groups,recolor,writeHeads_at]
    · cases h : group j <;> simp [targetWord,h,clearHeads,hj,recolor,writeHeads]
  simp_rw [eq]
  rw [replaced_heads_mean ey (fun b => F (recolor ey group b))]
  exact Fintype.expect_equiv (recolorEquiv ey group) (fun b => F (recolor ey group b)) F (fun _ => rfl)

end Levine.Triangle
