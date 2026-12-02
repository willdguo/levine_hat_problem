import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Finset.Max
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Pi
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! Finite selectors in Levine's two-player hat game.

All scores in this file are integer numerators. There is one term per
input word in a score and one term per pair of words in a correlation.
-/

namespace Levine.FiniteGame

open scoped BigOperators
open Finset

abbrev Word (n : ℕ) := Fin n → Bool
abbrev Strategy (n : ℕ) := Word n → Fin n

def winningCount {n : ℕ} (f g : Strategy n) : ℕ :=
  ((univ : Finset (Word n × Word n)).filter fun xy =>
    xy.1 (f xy.2) = true ∧ xy.2 (g xy.1) = true).card

def signed (b : Bool) : ℤ := if b then 1 else -1

def flip {n : ℕ} (w : Word n) : Word n := fun i => !(w i)

@[simp] theorem signed_not (b : Bool) : signed (!b) = -signed b := by
  cases b <;> decide

@[simp] theorem flip_twice {n : ℕ} (w : Word n) : flip (flip w) = w := by
  funext i
  simp [flip]

def flipEquiv (n : ℕ) : Word n ≃ Word n where
  toFun := flip
  invFun := flip
  left_inv := flip_twice
  right_inv := flip_twice

theorem sum_flip {n : ℕ} (h : Word n → ℤ) :
    (∑ x : Word n, h (flip x)) = ∑ x : Word n, h x :=
  Equiv.sum_comp (flipEquiv n) h

theorem sum_signed_coordinate {n : ℕ} (i : Fin n) :
    (∑ x : Word n, signed (x i)) = 0 := by
  have h := sum_flip (fun x : Word n => signed (x i))
  simp only [flip, signed_not, Finset.sum_neg_distrib] at h
  omega

theorem first_selected_marginal {n : ℕ} (f : Strategy n) :
    (∑ y : Word n, ∑ x : Word n, signed (x (f y))) = 0 := by
  simp [sum_signed_coordinate]

theorem second_selected_marginal {n : ℕ} (g : Strategy n) :
    (∑ y : Word n, ∑ x : Word n, signed (y (g x))) = 0 := by
  rw [Finset.sum_comm]
  simp [sum_signed_coordinate]

def score {n : ℕ} (g : Strategy n) (y : Word n) (i : Fin n) : ℤ :=
  ∑ x : Word n, signed (x i) * signed (y (g x))

def corrNumerator {n : ℕ} (f g : Strategy n) : ℤ :=
  ∑ y : Word n, score g y (f y)

private theorem signed_mul_le_one (b c : Bool) : signed b * signed c ≤ 1 := by
  cases b <;> cases c <;> decide

theorem corrNumerator_le_card_sq {n : ℕ} (f g : Strategy n) :
    corrNumerator f g ≤ (Fintype.card (Word n) : ℤ) ^ 2 := by
  calc
    corrNumerator f g ≤ ∑ _y : Word n, ∑ _x : Word n, (1 : ℤ) :=
      Finset.sum_le_sum fun y _ => Finset.sum_le_sum fun x _ =>
        signed_mul_le_one (x (f y)) (y (g x))
    _ = _ := by simp [pow_two]

theorem winningCount_as_sum {n : ℕ} (f g : Strategy n) :
    (winningCount f g : ℤ) =
      ∑ y : Word n, ∑ x : Word n,
        (if x (f y) = true ∧ y (g x) = true then (1 : ℤ) else 0) := by
  classical
  unfold winningCount
  rw [Finset.card_filter]
  push_cast
  rw [Fintype.sum_prod_type, Finset.sum_comm]

private theorem signed_indicator (b c : Bool) :
    4 * (if b = true ∧ c = true then (1 : ℤ) else 0) =
      1 + signed b + signed c + signed b * signed c := by
  cases b <;> cases c <;> decide

theorem four_mul_winningCount {n : ℕ} (f g : Strategy n) :
    4 * (winningCount f g : ℤ) =
      (Fintype.card (Word n) : ℤ) ^ 2 + corrNumerator f g := by
  rw [winningCount_as_sum]
  simp only [Finset.mul_sum, signed_indicator, Finset.sum_add_distrib,
    first_selected_marginal, second_selected_marginal, add_zero]
  simp [corrNumerator, score, pow_two]

theorem count_bound_iff_correlation_bound {n : ℕ} (f g : Strategy n) :
    20 * winningCount f g ≤ 7 * (Fintype.card (Word n)) ^ 2 ↔
      5 * corrNumerator f g ≤ 2 * (Fintype.card (Word n) : ℤ) ^ 2 := by
  have id := four_mul_winningCount f g
  constructor
  · intro h
    have hi : 20 * (winningCount f g : ℤ) ≤ 7 * (Fintype.card (Word n) : ℤ) ^ 2 := by
      exact_mod_cast h
    linarith
  · intro h
    have hi : 20 * (winningCount f g : ℤ) ≤ 7 * (Fintype.card (Word n) : ℤ) ^ 2 := by
      linarith
    exact_mod_cast hi

theorem score_flip {n : ℕ} (g : Strategy n) (y : Word n) (i : Fin n) :
    score g (flip y) i = -score g y i := by
  simp [score, flip, Finset.sum_neg_distrib]

private theorem exists_maximizer {n : ℕ} (hn : 0 < n) (s : Fin n → ℤ) :
    ∃ i : Fin n, ∀ j : Fin n, s j ≤ s i := by
  classical
  have h : (univ : Finset (Fin n)).Nonempty := ⟨⟨0, hn⟩, mem_univ _⟩
  simpa using Finset.exists_max_image univ s h

noncomputable def bestResponse {n : ℕ} (hn : 0 < n) (g : Strategy n) : Strategy n :=
  fun y => Classical.choose (exists_maximizer hn (score g y))

noncomputable def maxScore {n : ℕ} (hn : 0 < n) (g : Strategy n) (y : Word n) : ℤ :=
  score g y (bestResponse hn g y)

noncomputable def minScore {n : ℕ} (hn : 0 < n) (g : Strategy n) (y : Word n) : ℤ :=
  score g y (bestResponse hn g (flip y))

theorem score_le_maxScore {n : ℕ} (hn : 0 < n) (g : Strategy n) (y : Word n) (i : Fin n) :
    score g y i ≤ maxScore hn g y :=
  Classical.choose_spec (exists_maximizer hn (score g y)) i

theorem minScore_eq_neg_maxScore_flip {n : ℕ} (hn : 0 < n) (g : Strategy n) (y : Word n) :
    minScore hn g y = -maxScore hn g (flip y) := by
  simp [minScore, maxScore, score_flip]

theorem minScore_le_score {n : ℕ} (hn : 0 < n) (g : Strategy n) (y : Word n) (i : Fin n) :
    minScore hn g y ≤ score g y i := by
  rw [minScore_eq_neg_maxScore_flip]
  have h := score_le_maxScore hn g (flip y) i
  rw [score_flip] at h
  omega

theorem corrNumerator_le_bestResponse {n : ℕ} (hn : 0 < n) (f g : Strategy n) :
    corrNumerator f g ≤ corrNumerator (bestResponse hn g) g := by
  exact Finset.sum_le_sum fun y _ => score_le_maxScore hn g y (f y)

noncomputable def rangeSum {n : ℕ} (hn : 0 < n) (g : Strategy n) : ℤ :=
  ∑ y : Word n, (maxScore hn g y - minScore hn g y)

theorem rangeSum_eq_twice_bestCorrelation {n : ℕ} (hn : 0 < n) (g : Strategy n) :
    rangeSum hn g = 2 * corrNumerator (bestResponse hn g) g := by
  unfold rangeSum
  simp only [minScore_eq_neg_maxScore_flip, sub_neg_eq_add, Finset.sum_add_distrib, sum_flip]
  change _ = 2 * ∑ y : Word n, maxScore hn g y
  ring

theorem all_pairs_iff_range {n : ℕ} (hn : 0 < n) :
    (∀ f g : Strategy n, 20 * winningCount f g ≤ 7 * (Fintype.card (Word n)) ^ 2) ↔
      (∀ g : Strategy n, 5 * rangeSum hn g ≤ 4 * (Fintype.card (Word n) : ℤ) ^ 2) := by
  constructor
  · intro h g
    have hc := (count_bound_iff_correlation_bound (bestResponse hn g) g).mp
      (h (bestResponse hn g) g)
    rw [rangeSum_eq_twice_bestCorrelation]
    linarith
  · intro h f g
    apply (count_bound_iff_correlation_bound f g).mpr
    have hc := h g
    rw [rangeSum_eq_twice_bestCorrelation] at hc
    have hf := corrNumerator_le_bestResponse hn f g
    linarith

end Levine.FiniteGame
