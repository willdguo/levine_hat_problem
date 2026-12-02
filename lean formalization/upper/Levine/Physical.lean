import Levine.Anchor
import Levine.Finite
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.FieldSimp

/-! Actual hat indices supply the same character at all fifteen positions
of an anchor extension. The normalization makes all quantities expectations
under the uniform law on finite stacks. -/

namespace Levine

open Finset FiniteGame Anchor
open scoped BigOperators

abbrev Observations (n : ℕ) := Fin n → Bit

/-- The zero bit of the vector space encodes a positive hat sign. -/
def bitToHat : Bit ≃ Bool where
  toFun b := decide (b = 0)
  invFun h := if h then 0 else 1
  left_inv b := by fin_cases b <;> decide
  right_inv b := by cases b <;> decide

def physicalWord (n : ℕ) : Observations n ≃ Word n :=
  Equiv.piCongrRight (fun _ => bitToHat)

abbrev wordCount (n : ℕ) : ℕ := Fintype.card (Word n)

theorem wordCount_pos (n : ℕ) : (0 : ℝ) < wordCount n := Nat.cast_pos.mpr Fintype.card_pos

theorem observation_count (n : ℕ) : Fintype.card (Observations n) = wordCount n :=
  Fintype.card_congr (physicalWord n)

noncomputable def bestValue {n : ℕ} (hn : 0 < n) (g : Strategy n) : ℝ :=
  (corrNumerator (bestResponse hn g) g : ℝ) / (wordCount n : ℝ)^2

noncomputable def halfRange {n : ℕ} (hn : 0 < n) (g : Strategy n) (y : Observations n) : ℝ :=
  ((maxScore hn g (physicalWord n y) - minScore hn g (physicalWord n y) : ℤ) : ℝ) /
    (2 * (wordCount n : ℝ))

theorem bestValue_le_one {n : ℕ} (hn : 0 < n) (g : Strategy n) : bestValue hn g ≤ 1 := by
  unfold bestValue
  apply (div_le_iff₀ (sq_pos_of_pos (wordCount_pos n))).mpr
  rw [one_mul]
  exact_mod_cast corrNumerator_le_card_sq (bestResponse hn g) g

theorem sum_halfRange {n : ℕ} (hn : 0 < n) (g : Strategy n) :
    ∑ y : Observations n, halfRange hn g y = (wordCount n : ℝ) * bestValue hn g := by
  have hs : (∑ y : Word n, ((maxScore hn g y - minScore hn g y : ℤ) : ℝ)) =
      2 * (corrNumerator (bestResponse hn g) g : ℝ) := by
    exact_mod_cast rangeSum_eq_twice_bestCorrelation hn g
  unfold halfRange bestValue
  rw [← Finset.sum_div, (physicalWord n).sum_comp
    (fun y => ((maxScore hn g y - minScore hn g y : ℤ) : ℝ)), hs]
  field_simp [ne_of_gt (wordCount_pos n)]

theorem sum_physical_exterior {n : ℕ} (hn : 0 < n) (g : Strategy n)
    (T : Three →ₗ[Bit] Observations n) :
    ∑ y : Observations n, exterior (halfRange hn g) T y =
      (wordCount n : ℝ) * (8 * bestValue hn g) := by
  rw [sum_exterior, sum_halfRange]
  ring

def hatCharacter (b : Bit) : ℤ := signed (bitToHat b)

theorem hatCharacter_add (b c : Bit) : hatCharacter (b+c) = hatCharacter b * hatCharacter c := by
  fin_cases b <;> fin_cases c <;> decide

/-- Reading a fixed physical output coordinate is a single linear functional
on the formal cube. For a given hidden input word, Bob selects this functional
once, before comparing its values at different formal positions. -/
def selectedLabel {n : ℕ} (S : Four →ₗ[Bit] Observations n) (j : Fin n) : Four →ₗ[Bit] Bit :=
  (LinearMap.proj j).comp S

theorem witnessed_gap {n : ℕ} (hn : 0 < n) (g : Strategy n)
    (S : Four →ₗ[Bit] Observations n) (v : Four) :
    let y := physicalWord n (S v)
    maxScore hn g y - minScore hn g y =
      ∑ x : Word n, (signed (x (bestResponse hn g y)) -
        signed (x (bestResponse hn g (flip y)))) * hatCharacter (selectedLabel S (g x) v) := by
  dsimp only
  simp only [sub_mul, Finset.sum_sub_distrib]
  rfl

theorem halfRange_eq_shared_label {n : ℕ} (hn : 0 < n) (g : Strategy n)
    (S : Four →ₗ[Bit] Observations n) (v : Four) :
    let y := physicalWord n (S v)
    halfRange hn g (S v) =
      ((∑ x : Word n, (signed (x (bestResponse hn g y)) - signed (x (bestResponse hn g (flip y)))) *
        hatCharacter (selectedLabel S (g x) v) : ℤ) : ℝ) / (2 * (wordCount n : ℝ)) := by
  dsimp only
  unfold halfRange
  rw [witnessed_gap hn g S v]

theorem count_bound_of_bestValue {n : ℕ} (hn : 0 < n) (f g : Strategy n)
    (h : bestValue hn g ≤ 2/5) :
    20 * winningCount f g ≤ 7 * (wordCount n)^2 := by
  apply (count_bound_iff_correlation_bound f g).mpr
  have hc := (div_le_iff₀ (sq_pos_of_pos (wordCount_pos n))).mp h
  have hf : (corrNumerator f g : ℝ) ≤ (corrNumerator (bestResponse hn g) g : ℝ) := by
    exact_mod_cast corrNumerator_le_bestResponse hn f g
  have hi : (5 : ℝ) * corrNumerator f g ≤ 2 * (wordCount n : ℝ)^2 := by linarith
  exact_mod_cast hi

end Levine
