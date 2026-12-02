import Levine.Physical
import Levine.Triangle
import Levine.TriangleReference

/-! Physical score columns. A selector may use every coordinate of its
input. Conditioning on a monochromatic triple gives an ordinary game
on independent hats. Orthogonality handles the other correct labels. -/

namespace Levine.Triangle

open FiniteGame Finset
open scoped BigOperators Classical

noncomputable def eventCorrelation {n : ℕ} (s : Finset (Word n)) (f g : Strategy n) :=
  𝔼 y : Word n, 𝔼 x : Word n,
    if x ∈ s then sign (x (f y)) * sign (y (g x)) else 0

noncomputable def column {n : ℕ} (s : Finset (Word n)) (g : Strategy n) (k j : Fin n) :=
  𝔼 x : Word n, if x ∈ s ∧ g x = j then sign (x k) else 0

private theorem signed_cast (b : Bool) : (signed b : ℝ) = sign b := by
  cases b <;> norm_num [signed, sign]

private theorem event_as_count {n : ℕ} (s : Finset (Word n)) (f g : Strategy n) :
    eventCorrelation s f g =
      ((∑ y, ∑ x, if x ∈ s then signed (x (f y)) * signed (y (g x)) else 0 : ℤ) : ℝ) /
        (wordCount n : ℝ)^2 := by
  unfold eventCorrelation
  simp only [Fintype.expect_eq_sum_div_card, ← Finset.sum_div, div_div, wordCount, sq]
  push_cast
  simp [signed_cast]

theorem eventCorrelation_univ {n : ℕ} (f g : Strategy n) :
    eventCorrelation univ f g = (corrNumerator f g : ℝ)/(wordCount n : ℝ)^2 := by
  simp [event_as_count, corrNumerator, score]

private theorem column_score {n : ℕ} (s : Finset (Word n)) (g : Strategy n) (y : Word n) (k : Fin n) :
    (∑ j, column s g k j * sign (y j)) =
      𝔼 x, if x ∈ s then sign (x k) * sign (y (g x)) else 0 := by
  simp only [column, Finset.expect_mul]
  rw [← Finset.expect_sum_comm]
  apply Finset.expect_congr rfl
  intro x _
  by_cases hx : x ∈ s
  · simp [hx, ite_mul]
  · simp [hx]

/-- Each output bit is independent and appears with exactly the
physical first-moment column of the corresponding selected label. -/
theorem eventCorrelation_spectral {n : ℕ} (s : Finset (Word n)) (f g : Strategy n) :
    eventCorrelation s f g ≤ Real.sqrt ((∑ k, ∑ j, (column s g k j)^2) / 2) := by
  let S (y : Word n) (k : Fin n) := ∑ j, column s g k j * sign (y j)
  have corr : eventCorrelation s f g = 𝔼 y, S y (f y) := by
    simp only [eventCorrelation, S, column_score]
  have antisym (y : Word n) (k : Fin n) : S (FiniteGame.flip y) k = -S y k := by
    simp [S, FiniteGame.flip, Finset.sum_neg_distrib]
  have hflip := Fintype.expect_equiv (flipEquiv n)
    (fun y => -S y (f (FiniteGame.flip y))) (fun y => S y (f y))
    (fun y => (antisym y (f (FiniteGame.flip y))).symm)
  rw [Finset.expect_neg_distrib] at hflip
  have hgap := mean_selected_half_gap (column s g) f (fun y => f (FiniteGame.flip y))
  change (𝔼 y, (S y (f y) - S y (f (FiniteGame.flip y)))/2) ≤ _ at hgap
  rw [← Finset.expect_div, Finset.expect_sub_distrib] at hgap
  rw [corr]
  linarith

/-- A single monochromatic triple has mass one quarter. Replacing
its three input hats by a common bit identifies its conditional
correlation with the correlation of two genuine finite selectors. -/
theorem mono_event_correlation {n : ℕ} (ex : Fin 3 ↪ Fin n) (f g : Strategy n) :
    eventCorrelation (univ.filter (fun x : Word n => mono (headWord ex x))) f g =
      (corrNumerator (fun y => retractIndex ex (f y)) (fun x => g (collapse ex x)) : ℝ) /
        (4 * (wordCount n : ℝ)^2) := by
  have H : corrNumerator (fun y => retractIndex ex (f y)) (fun x => g (collapse ex x)) =
      4 * ∑ y, ∑ x : Word n, if mono (headWord ex x) then
        signed (x (f y)) * signed (y (g x)) else 0 := by
    unfold corrNumerator score
    simp_rw [← collapse_apply]
    have h (y : Word n) := sum_collapse ex (fun x => signed (x (f y)) * signed (y (g x)))
    simp_rw [h, ← Finset.mul_sum]
  rw [H, event_as_count]
  simp only [mem_filter, mem_univ, true_and, Int.cast_mul, Int.cast_ofNat]
  ring

private theorem event_le_mass {n : ℕ} (s : Finset (Word n)) (f g : Strategy n) :
    eventCorrelation s f g ≤ (s.card : ℝ)/wordCount n := by
  have h (x y : Word n) : (if x ∈ s then sign (x (f y)) * sign (y (g x)) else 0) ≤
      if x ∈ s then (1 : ℝ) else 0 := by
    by_cases hx : x ∈ s
    · simp only [if_pos hx]
      cases x (f y) <;> cases y (g x) <;> norm_num [sign]
    · simp [hx]
  have h' (y : Word n) := Finset.expect_le_expect (s := (univ : Finset (Word n))) (fun x _ => h x y)
  have hh := Finset.expect_le_expect (s := (univ : Finset (Word n))) (fun y _ => h' y)
  simpa [eventCorrelation, Fintype.expect_eq_sum_div_card, wordCount,
    Finset.sum_boole, ne_of_gt (wordCount_pos n)] using hh

/-- Split an actual selector into its correct-label, wrong-label,
and monochromatic parts. The quarter term retains the full value of
the ordinary finite game arising after the three hats have been merged. -/
theorem spectral_alternative {n : ℕ} (ex : Fin 3 ↪ Fin n) (f g : Strategy n)
    (correct wrong : Finset (Word n))
    (cover : ∀ x, (x ∈ correct ∨ x ∈ wrong) ↔ ¬ mono (headWord ex x))
    (unique : Disjoint correct wrong) :
    (corrNumerator f g : ℝ)/(wordCount n : ℝ)^2 ≤
      Real.sqrt ((∑ k, ∑ j, (column correct g k j)^2)/2) + (wrong.card : ℝ)/wordCount n +
      (corrNumerator (fun y => retractIndex ex (f y)) (fun x => g (collapse ex x)) : ℝ) /
        (4*(wordCount n : ℝ)^2) := by
  let monoSet := univ.filter (fun x : Word n => mono (headWord ex x))
  have H : eventCorrelation univ f g =
      eventCorrelation correct f g + eventCorrelation wrong f g + eventCorrelation monoSet f g := by
    unfold eventCorrelation
    simp only [← Finset.expect_add_distrib, mem_univ, if_true]
    apply Finset.expect_congr rfl
    intro y _
    apply Finset.expect_congr rfl
    intro x _
    have u : x ∈ correct → x ∉ wrong := fun hx => Finset.disjoint_left.mp unique hx
    have c := cover x
    by_cases hc : x ∈ correct <;> by_cases hw : x ∈ wrong <;> by_cases hm : mono (headWord ex x)
    all_goals simp_all [monoSet]
  rw [eventCorrelation_univ, mono_event_correlation] at H
  linarith [eventCorrelation_spectral correct f g, event_le_mass wrong f g]

end Levine.Triangle
