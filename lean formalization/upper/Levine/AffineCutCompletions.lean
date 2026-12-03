import Levine.PartialStarCuts
import Levine.WeightedCuts

/-! A partial graph specifies some cuts that every completion contains
and a set in which every remaining cut must lie. Averaging a price over
the compulsory cuts gives a bound that applies to all completions. An
integer threshold bounds the sum of the smallest possible contributions
without choosing which of the optional cuts occur. -/
namespace Levine.AffineCutCompletions

open Anchor Finset
open scoped Classical BigOperators

section Threshold

variable {α : Type*} [DecidableEq α]

def allowance (available compulsory : Finset α) (size : ℕ) (g : α → ℤ) (t : ℤ) : ℤ :=
  (∑ x ∈ compulsory, g x) + ((size : ℤ) - compulsory.card) * t -
    ∑ x ∈ available \ compulsory, max 0 (t - g x)

theorem allowance_le (actual available compulsory : Finset α)
    (required : compulsory ⊆ actual) (possible : actual ⊆ available)
    (g : α → ℤ) (t : ℤ) :
    allowance available compulsory actual.card g t ≤ ∑ x ∈ actual, g x := by
  have loss := sum_le_sum_of_subset_of_nonneg
    (sdiff_subset_sdiff possible (Subset.rfl : compulsory ⊆ compulsory))
    (f:=fun x => max 0 (t - g x)) (fun _ _ _ => le_max_left _ _)
  have per (x : α) : t - max 0 (t - g x) ≤ g x := by
    have h := le_max_right (0:ℤ) (t - g x)
    omega
  have sum := sum_le_sum (s:=actual \ compulsory) (fun x _ => per x)
  rw [sum_sub_distrib, sum_const, nsmul_eq_mul, card_sdiff_of_subset required,
    Nat.cast_sub (card_le_card required)] at sum
  have parts := sum_sdiff (f:=g) required
  unfold allowance
  linarith only [sum, loss, parts]

end Threshold

section Averages

variable {V : Type*} [AddCommGroup V] [Module Bit V] [Fintype V]

noncomputable def points (S : Submodule Bit V) : Finset V :=
  (univ : Finset S).map (Function.Embedding.subtype fun x => x ∈ S)

def translateSum (moves : Finset V) (f : V → ℤ) (x : V) : ℤ :=
  ∑ h ∈ moves, f (x + h)

theorem translated_total (S : Submodule Bit V) (moves : Finset V)
    (inside : ∀ h ∈ moves, h ∈ S) (f : V → ℤ) :
    (∑ x ∈ points S, translateSum moves f x) = (moves.card : ℤ) * ∑ x : S, f x.val := by
  classical
  rw [points, sum_map]
  change (∑ x : S, ∑ h ∈ moves, f (x.val+h)) = _
  rw [sum_comm]
  calc
    _ = ∑ _h ∈ moves, ∑ x : S, f x.val := by
      apply sum_congr rfl
      intro h hh
      exact Equiv.sum_comp (Equiv.addRight (⟨h, inside h hh⟩ : S)) (fun x : S => f x.val)
    _ = _ := by simp

/-- The compulsory points need not be all of the known shifts. Taking
both sets to be the known subspace counts its zero coset exactly. -/
theorem nonnegative [DecidableEq V] (S : Submodule Bit V)
    (moves available compulsory : Finset V) (someMove : moves.Nonempty)
    (inside : ∀ h ∈ moves, h ∈ S) (required : compulsory ⊆ points S)
    (possible : points S ⊆ available) (f : V → ℤ) (t : ℤ)
    (paid : 0 ≤ allowance available compulsory (Fintype.card S) (translateSum moves f) t) :
    0 ≤ ∑ x : S, f x.val := by
  have count : (points S).card = Fintype.card S := by simp [points]
  have bound := allowance_le (points S) available compulsory required possible (translateSum moves f) t
  rw [count, translated_total S moves inside f] at bound
  have positive : (0 : ℤ) < moves.card := by exact_mod_cast card_pos.mpr someMove
  by_contra! negative
  exact (not_lt_of_ge (paid.trans bound)) (mul_neg_of_pos_of_neg positive negative)

end Averages

end Levine.AffineCutCompletions
