import Levine.FiveHatReferences
import Levine.ObservedHats

/-! The five visible hats and the unobserved fair hats. At each visible
word, two hats of which at least one is unobserved have expected
absolute sign difference at most one. -/

namespace Levine.FiveHats.HiddenSigns

open FiniteGame Finset
open scoped BigOperators

abbrev Hat (m : ℕ) := Head ⊕ Fin m

def value {m : ℕ} (x : FlipPattern) (h : Word m) : Hat m → ℤ
  | .inl j => wordSign x j
  | .inr j => signed (h j)

def location {m : ℕ} : Hat m → Option Head
  | .inl j => some j
  | .inr _ => none

def weight (m : ℕ) : ℚ := (Fintype.card (Word m) : ℚ)⁻¹

theorem weight_nonneg (m : ℕ) : 0 ≤ weight m := by unfold weight; positivity
theorem weight_total (m : ℕ) : (∑ _ : Word m, weight m) = 1 :=
  ObservedHats.uniform_total

private def flipAt {m : ℕ} (j : Fin m) (h : Word m) : Word m :=
  fun k => if k = j then !(h k) else h k

private theorem flipAt_twice {m : ℕ} (j : Fin m) (h : Word m) : flipAt j (flipAt j h) = h := by
  funext k
  by_cases hk : k = j <;> simp [flipAt, hk]

private def flipAtEquiv {m : ℕ} (j : Fin m) : Word m ≃ Word m where
  toFun := flipAt j
  invFun := flipAt j
  left_inv := flipAt_twice j
  right_inv := flipAt_twice j

private theorem cross_sum {m : ℕ} {i j : Fin m} (hij : i ≠ j) :
    (∑ h : Word m, signed (h i) * signed (h j)) = 0 := by
  have h := (flipAtEquiv i).sum_comp (fun h : Word m => signed (h i) * signed (h j))
  change (∑ h : Word m, signed (flipAt i h i) * signed (flipAt i h j)) = _ at h
  simp only [flipAt, ↓reduceIte, Ne.symm hij, signed_not, neg_mul,
    Finset.sum_neg_distrib] at h
  omega

private theorem abs_sign_diff (a b : Bool) : |signed a - signed b| = 1 - signed a * signed b := by
  cases a <;> cases b <;> decide

private theorem head_hidden {m : ℕ} (a : Bool) (j : Fin m) :
    (∑ h : Word m, |signed a - signed (h j)|) = Fintype.card (Word m) := by
  simp [abs_sign_diff, Finset.sum_sub_distrib, ← Finset.mul_sum, sum_signed_coordinate]

private theorem hidden_hidden {m : ℕ} (i j : Fin m) :
    (∑ h : Word m, |signed (h i) - signed (h j)|) ≤ Fintype.card (Word m) := by
  by_cases hij : i = j
  · simp [hij]
  · simp [abs_sign_diff, Finset.sum_sub_distrib, cross_sum hij]

theorem difference_sum {m : ℕ} (x : FlipPattern) (u v : Hat m)
    (h : location u = none ∨ location v = none) :
    (∑ s : Word m, |value x s u - value x s v|) ≤ Fintype.card (Word m) := by
  cases u with
  | inl i =>
    cases v with
    | inl j => simp [location] at h
    | inr j => exact (head_hidden (x.val.testBit (4-i.val)) j).le
  | inr i =>
    cases v with
    | inl j =>
      simp only [value, abs_sub_comm (signed _)]
      exact (head_hidden (x.val.testBit (4-j.val)) i).le
    | inr j => exact hidden_hidden i j

theorem difference_mean {m : ℕ} (x : FlipPattern) (u v : Hat m)
    (h : location u = none ∨ location v = none) :
    (∑ s : Word m, weight m * |(value x s u : ℚ) - (value x s v : ℚ)|) ≤ 1 := by
  rw [← Finset.mul_sum]
  have hd : (∑ s : Word m, |(value x s u : ℚ) - (value x s v : ℚ)|) ≤
      (Fintype.card (Word m) : ℚ) := by exact_mod_cast difference_sum x u v h
  have hc : (Fintype.card (Word m) : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr Fintype.card_ne_zero
  simpa [weight, hc] using mul_le_mul_of_nonneg_left hd (weight_nonneg m)

end Levine.FiveHats.HiddenSigns
