import Levine.Quotient.Transform

/-! The subspace census can grow a space one dimension at a time. A
nontrivial binary space with mean leader distance below the cutoff has
a proper hyperplane satisfying the same strict inequality. -/

namespace Levine.Quotient

open Anchor Finset
open scoped BigOperators Classical

private theorem dot_add_left {d : ℕ} (a b x : Cube d) :
    dot (a+b) x = dot a x + dot b x := by
  simp [dot, add_mul, sum_add_distrib]

private theorem total_character {d : ℕ} (x : Cube d) :
    (∑ a, character (dot a x)) = if x = 0 then (Fintype.card (Cube d) : ℤ) else 0 := by
  by_cases hx : x = 0
  · simp [hx, dot]
  · rw [if_neg hx]
    obtain ⟨i,hi⟩ : ∃ i, x i ≠ 0 := by
      by_contra! hh
      exact hx (funext hh)
    let c : Cube d := fun j ↦ if i = j then 1 else 0
    have hc : dot c x = x i := by simp [dot, c, ite_mul]
    have h := Equiv.sum_comp (Equiv.addLeft c) (fun a : Cube d ↦ character (dot a x))
    change (∑ a, character (dot (c+a) x)) = ∑ a, character (dot a x) at h
    simp only [dot_add_left, character_add, hc, show character (x i) = -1 by simp [character, hi],
      neg_one_mul, sum_neg_distrib] at h
    omega

theorem sum_coefficients {d : ℕ} (f : Cube d → ℤ) :
    (∑ a, coefficient f a) = (Fintype.card (Cube d) : ℤ) * f 0 := by
  unfold coefficient
  rw [sum_comm]
  simp_rw [← Finset.sum_mul, total_character]
  simp [ite_mul]

def hyperplaneMass {d : ℕ} (f : Cube d → ℤ) (a : Cube d) : ℤ :=
  ∑ x, if dot a x = 0 then f x else 0

private theorem twice_hyperplaneMass {d : ℕ} (f : Cube d → ℤ) (a : Cube d) :
    2 * hyperplaneMass f a = (∑ x, f x) + coefficient f a := by
  unfold hyperplaneMass coefficient
  rw [Finset.mul_sum, ← sum_add_distrib]
  apply sum_congr rfl
  intro x _
  by_cases h : dot a x = 0 <;> simp [character, h]
  all_goals ring

theorem negative_hyperplane {d : ℕ} (f : Cube (d+1) → ℤ)
    (h0 : f 0 < 0) (hall : (∑ x, f x) < 0) :
    ∃ a : Cube (d+1), a ≠ 0 ∧ hyperplaneMass f a < 0 := by
  by_contra! hn
  let N : ℤ := Fintype.card (Cube (d+1))
  let M := ∑ x, f x
  have hN : 2 ≤ N := by
    have hcard := Fintype.one_lt_card_iff_nontrivial.mpr (inferInstance : Nontrivial (Cube (d+1)))
    have htwo : (1:ℤ) < N := by dsimp only [N]; exact_mod_cast hcard
    omega
  have ht := Finset.sum_congr (s₁ := (univ : Finset (Cube (d+1)))) rfl
    (fun a _ ↦ twice_hyperplaneMass f a)
  simp only [← Finset.mul_sum, sum_add_distrib, sum_const, card_univ, nsmul_eq_mul,
    sum_coefficients] at ht
  have hmass : (∑ a, hyperplaneMass f a) ≥ M := by
    have hz : hyperplaneMass f 0 = M := by simp [hyperplaneMass, M, dot]
    have hrest := Finset.sum_nonneg (s := univ.erase (0:Cube (d+1)))
      (fun a ha ↦ hn a (mem_erase.mp ha).1)
    rw [← Finset.sum_erase_add _ _ (mem_univ (0:Cube (d+1))), hz]
    linarith
  change 2 * (∑ a, hyperplaneMass f a) = N * M + N * f 0 at ht
  have hd : (N-2)*M ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by omega) hall.le
  have hstrict : N * f 0 < 0 := mul_neg_of_pos_of_neg (by omega) h0
  nlinarith

/-- The weights may be pulled back along any injective linear chart of a
subspace. The witness is the nonzero normal of a codimension-one section. -/
theorem below_cutoff_hyperplane {d : ℕ} (w : Cube (d+1) → ℤ) (hw : w 0 = 0)
    (hm : 2 * (∑ x, w x) < 7 * (Fintype.card (Cube (d+1)) : ℤ)) :
    ∃ a : Cube (d+1), a ≠ 0 ∧
      2 * (∑ x, if dot a x = 0 then w x else 0) <
      7 * (∑ x : Cube (d+1), if dot a x = 0 then (1 : ℤ) else 0) := by
  let f := fun x ↦ 2*w x - 7
  have hf0 : f 0 < 0 := by simp [f, hw]
  have hf : (∑ x, f x) < 0 := by
    simpa only [f, sum_sub_distrib, ← Finset.mul_sum, sum_const, card_univ, nsmul_eq_mul,
      mul_comm (Fintype.card (Cube (d+1)) : ℤ), sub_neg] using hm
  obtain ⟨a,hn,ha⟩ := negative_hyperplane f hf0 hf
  refine ⟨a,hn,?_⟩
  have he : hyperplaneMass f a =
      2 * (∑ x, if dot a x = 0 then w x else 0) -
      7 * (∑ x : Cube (d+1), if dot a x = 0 then (1:ℤ) else 0) := by
    simp only [hyperplaneMass, Finset.mul_sum, ← sum_sub_distrib]
    apply sum_congr rfl
    intro x _
    split <;> simp [f]
  omega

end Levine.Quotient
