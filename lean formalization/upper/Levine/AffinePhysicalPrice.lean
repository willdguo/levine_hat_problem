import Levine.AffineCutCompletions

/-! A certificate on a partially specified graph applies to every
completion with the given cut-space size. The decoder may depend on
all of the ambient hats. -/
namespace Levine.AffineCutCompletions

open Anchor CutSpace FiniteGame QuotientBridge Finset
open scoped Classical BigOperators

theorem excludes {n : ℕ} (i j : Point → Fin n) (w : Point → ℕ) (positive : ∃ a, 0 < w a)
    (f : (Point → Bit) → ℤ)
    (cap : ∀ c ∈ LinearMap.range (cutMap i j),
      f c ≤ 16 * (∑ a, (w a : ℤ)) - 5 * WeightedCuts.unsigned w (bits c))
    (moves available compulsory : Finset (Point → Bit)) (someMove : moves.Nonempty)
    (inside : ∀ h ∈ moves, h ∈ LinearMap.range (cutMap i j))
    (required : compulsory ⊆ points (LinearMap.range (cutMap i j)))
    (possible : points (LinearMap.range (cutMap i j)) ⊆ available) (t : ℤ)
    (paid : 0 ≤ allowance available compulsory (Nat.card (LinearMap.range (cutMap i j)))
      (translateSum moves f) t) (rule : Word n → Four →ₗ[Bit] Bit) : ¬GraphRelabel.High i j rule := by
  intro high
  let S := LinearMap.range (cutMap i j)
  have align (g : S → ℤ) (a b : Fintype S) :
      (∑ x ∈ @univ S a, g x) = ∑ x ∈ @univ S b, g x := by
    cases Subsingleton.elim a b
    rfl
  have cardOf (a : Fintype S) : @Fintype.card S a = Nat.card S :=
    (@Nat.card_eq_fintype_card S a).symm
  have value : 0 ≤ ∑ x : S, f x.val := by
    have h := nonnegative S moves available compulsory someMove inside required possible f t (by
      rw [cardOf]
      exact paid)
    exact h.trans_eq (align (fun x => f x.val) _ _)
  have bound := sum_le_sum (s:=(univ : Finset S)) (fun x _ => cap x.val x.property)
  simp only [sum_sub_distrib, sum_const, card_univ, nsmul_eq_mul, ← Finset.mul_sum] at bound
  have large := WeightedCuts.unsigned_screen w positive i j rule high
  have sum : rangeSum (cutMap i j) (fun c => WeightedCuts.unsigned w (bits c)) =
      ∑ x : S, WeightedCuts.unsigned w (bits x.val) := align _ _ _
  change 16 * (Nat.card S : ℤ) * _ < _ at large
  rw [sum, Nat.card_eq_fintype_card] at large
  linarith only [value, bound, large]

end Levine.AffineCutCompletions
