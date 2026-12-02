import Levine.Anchor

/-! Averaging over a fixed subgroup of flips in the five-hat case. -/

namespace Levine.Anchor

open Finset
open scoped BigOperators Classical

variable {A : Type*} [AddCommGroup A] [Module Bit A] [Fintype A]

omit [Module Bit A] in
private theorem coset_shift (K : AddSubgroup A) (r : A → ℝ) (x : A) (t : K) :
    (∑ k : K, r (x + t.1 + k.1)) = ∑ k : K, r (x + k.1) := by
  have h : (∑ k : K, r (x + (t+k).1)) = ∑ k : K, r (x + k.1) :=
    Equiv.sum_comp (Equiv.addLeft t) (fun k : K => r (x + k.1))
  simpa only [add_assoc, AddSubgroup.coe_add] using h

/-- Each translate in the anchor row permutes the coset on which we average. -/
theorem sum_exterior_coset (r : A → ℝ) (T : Three →ₗ[Bit] A) (K : AddSubgroup A)
    (hT : ∀ u, T u ∈ K) (x : A) :
    (∑ k : K, exterior r T (x + k.1)) = 8 * ∑ k : K, r (x + k.1) := by
  unfold exterior
  rw [Finset.sum_comm]
  have shift (u : Three) :
      (∑ k : K, r (T u + (x + k.1))) = ∑ k : K, r (x + k.1) := by
    simpa only [add_assoc, add_left_comm, add_comm] using
      coset_shift K r x ⟨T u, hT u⟩
  simp_rw [shift]
  have hc : Fintype.card Three = 8 := by decide
  simp [hc]

/-- A high seed controls its whole coset. Cosets without a high seed already
satisfy the bound pointwise. All sums here are unnormalized. -/
theorem sum_le_of_high_coset (r : A → ℝ) (T : Three →ₗ[Bit] A) (K : AddSubgroup A)
    (hT : ∀ u, T u ∈ K)
    (high : ∀ z, (16 : ℝ)/5 < exterior r T z →
      ∑ k : K, r (z + k.1) ≤ (Fintype.card K : ℝ) * (2/5)) :
    (∑ z : A, exterior r T z) ≤ (Fintype.card A : ℝ) * (16/5) := by
  classical
  have localBound (x : A) :
      ∑ k : K, exterior r T (x + k.1) ≤ (Fintype.card K : ℝ) * (16/5) := by
    by_cases hh : ∃ t : K, 16/5 < exterior r T (x + t.1)
    · obtain ⟨t, ht⟩ := hh
      have hr := high (x + t.1) ht
      rw [coset_shift K r x t] at hr
      rw [sum_exterior_coset r T K hT x]
      linarith
    · push_neg at hh
      calc
        _ ≤ ∑ _ : K, (16 : ℝ)/5 := Finset.sum_le_sum (fun k _ => hh k)
        _ = _ := by simp
  have havg := Finset.sum_le_sum (s := (univ : Finset A)) (fun x _ => localBound x)
  rw [Finset.sum_comm] at havg
  have shift (k : K) :
      (∑ x : A, exterior r T (x+k.1)) = ∑ x : A, exterior r T x :=
    Equiv.sum_comp (Equiv.addRight k.1) (exterior r T)
  simp_rw [shift] at havg
  simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul] at havg
  have hc : (0 : ℝ) < Fintype.card K := Nat.cast_pos.mpr Fintype.card_pos
  apply (le_of_mul_le_mul_left _ hc)
  linarith

end Levine.Anchor
