import Levine.FiveHatPairedRouting

/-! The movement radii for the second template's merged normals depend
on the source word, destination bin, and sign. The integer comparisons
check the sum of the 32 true contrast bounds at every axis. -/

namespace Levine.FiveHats.Paired.Second

open Finset
open Distinct (Move Mode data referenceInt reference_eq jump)
open scoped BigOperators

private def radii (x : FlipPattern) : Array ℤ :=
  match x.val with
  | 0 => #[1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
  | 1 => #[9, 10, 10, 9, 12, 8, 17, 8, 10, 1, 9, 9]
  | 2 => #[10, 9, 12, 8, 17, 8, 10, 1, 9, 10, 9, 9]
  | 3 => #[8, 10, 11, 7, 27, 6, 8, 9, 9, 1, 9, 9]
  | 4 => #[12, 8, 17, 8, 10, 1, 9, 10, 10, 9, 9, 9]
  | 5 => #[10, 10, 25, 7, 9, 12, 14, 8, 10, 1, 10, 10]
  | 6 => #[11, 7, 27, 6, 8, 9, 9, 1, 8, 10, 9, 9]
  | 7 => #[8, 9, 27, 6, 11, 7, 8, 10, 9, 1, 9, 9]
  | 8 => #[17, 8, 10, 1, 9, 10, 10, 9, 12, 8, 9, 9]
  | 9 => #[14, 8, 10, 1, 10, 10, 25, 7, 9, 12, 10, 10]
  | 10 => #[25, 7, 9, 12, 14, 8, 10, 1, 10, 10, 10, 10]
  | 11 => #[14, 8, 9, 12, 25, 7, 10, 10, 10, 1, 10, 10]
  | 12 => #[27, 6, 8, 9, 9, 1, 8, 10, 11, 7, 9, 9]
  | 13 => #[25, 7, 10, 10, 10, 1, 14, 8, 9, 12, 10, 10]
  | 14 => #[27, 6, 11, 7, 8, 10, 9, 1, 8, 9, 9, 9]
  | 15 => #[17, 8, 12, 8, 10, 9, 9, 10, 10, 1, 9, 9]
  | 16 => #[10, 1, 9, 10, 10, 9, 12, 8, 17, 8, 9, 9]
  | 17 => #[9, 1, 8, 10, 11, 7, 27, 6, 8, 9, 9, 9]
  | 18 => #[10, 1, 10, 10, 25, 7, 9, 12, 14, 8, 10, 10]
  | 19 => #[9, 1, 8, 9, 27, 6, 11, 7, 8, 10, 9, 9]
  | 20 => #[9, 12, 14, 8, 10, 1, 10, 10, 25, 7, 10, 10]
  | 21 => #[10, 1, 14, 8, 9, 12, 25, 7, 10, 10, 10, 10]
  | 22 => #[9, 12, 25, 7, 10, 10, 10, 1, 14, 8, 10, 10]
  | 23 => #[10, 1, 17, 8, 12, 8, 10, 9, 9, 10, 9, 9]
  | 24 => #[8, 9, 9, 1, 8, 10, 11, 7, 27, 6, 9, 9]
  | 25 => #[8, 10, 9, 1, 8, 9, 27, 6, 11, 7, 9, 9]
  | 26 => #[10, 10, 10, 1, 14, 8, 9, 12, 25, 7, 10, 10]
  | 27 => #[9, 10, 10, 1, 17, 8, 12, 8, 10, 9, 9, 9]
  | 28 => #[11, 7, 8, 10, 9, 1, 8, 9, 27, 6, 9, 9]
  | 29 => #[10, 9, 9, 10, 10, 1, 17, 8, 12, 8, 9, 9]
  | 30 => #[12, 8, 10, 9, 9, 10, 10, 1, 17, 8, 9, 9]
  | _ => #[1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]

def denom (m : Move) : ℤ := (radii m.1)[2*m.2.1.val + (if m.2.2 then 1 else 0)]!

private theorem denom_positive : ∀ m, 0 < denom m := by decide +kernel
theorem denom_pos (m : Move) : 0 < denom m := denom_positive m

def scaledHead (m : Move) (z : FlipPattern) (i : Head) : ℤ :=
  referenceInt z i * denom m + 32 * (wordSign m.1 i * jump m z)

def scaledAway (m : Move) (z : FlipPattern) : ℤ := 32 * |jump m z|

def numerator (m : Move) (z : FlipPattern) : ContrastKind → ℤ
  | .heads i k => scaledHead m z i - scaledHead m z k
  | .headOutside i true => scaledHead m z i + scaledAway m z + 2 * denom m
  | .headOutside i false => -scaledHead m z i + scaledAway m z + 2 * denom m
  | .outsiders => 2 * scaledAway m z + 2 * denom m

theorem axis_value (m : Move) (z : FlipPattern) (k : ContrastKind) :
    contrast data.base data.slope (singleMove m (1 / (denom m : ℚ))) z k =
      (numerator m z k : ℚ) / (32 * (denom m : ℚ)) := by
  rw [Moves.contrast_eq]
  simp only [singleMove, mul_ite, mul_zero, Finset.sum_ite_eq', mem_univ,
    ↓reduceIte, reference_eq]
  have hd : (denom m : ℚ) ≠ 0 := by exact_mod_cast (denom_pos m).ne'
  cases k with
  | heads i k =>
    simp [data, numerator, scaledHead, contrastValue]
    field_simp [hd]
  | headOutside i b =>
    cases b <;> simp [data, numerator, scaledHead, scaledAway, contrastValue]
      <;> field_simp [hd] <;> ring
  | outsiders =>
    simp [data, numerator, scaledAway, contrastValue]
    field_simp [hd]
    ring

def cap (m : Move) (z : FlipPattern) : ℤ := univ.sup' univ_nonempty (numerator m z)

theorem ray_le_of_integers (m : Move)
    (h : 5 * (∑ z, cap m z) ≤ 4096 * denom m) :
    data.meanHalfRange (singleMove m (1 / (denom m : ℚ))) ≤ 2 / 5 := by
  have hd : (0 : ℚ) < denom m := by exact_mod_cast denom_pos m
  have hd' : (0 : ℚ) < 32 * (denom m : ℚ) := by positivity
  apply (div_le_iff₀ (by norm_num : (0 : ℚ) < 64)).mpr
  calc
    _ ≤ ∑ z : FlipPattern, (cap m z : ℚ) / (32 * (denom m : ℚ)) := by
      unfold sumMax
      apply Finset.sum_le_sum
      intro z _
      apply Finset.sup'_le
      intro k _
      rw [axis_value]
      exact div_le_div_of_nonneg_right
        (by exact_mod_cast Finset.le_sup' (numerator m z) (mem_univ k)) hd'.le
    _ ≤ _ := by
      rw [← Finset.sum_div, ← Int.cast_sum, div_le_iff₀ hd']
      have hrat : (5 : ℚ) * ((∑ z, cap m z : ℤ) : ℚ) ≤ 4096 * (denom m : ℚ) := by
        exact_mod_cast h
      linarith

private theorem mean_of_axes (p : Move → ℚ) (hp : ∀ j, 0 ≤ p j)
    (hprice : ∑ m, (denom m : ℚ) * p m ≤ 1)
    (hchecks : ∀ m, 5 * (∑ z, cap m z) ≤ 4096 * denom m) :
    data.meanHalfRange p ≤ 2 / 5 := by
  have h64 : (0 : ℚ) < 64 := by norm_num
  apply (div_le_iff₀ h64).mpr
  apply sumMax_le_of_intercepts data.base data.slope (fun m => (denom m : ℚ)) p
    1 _ (by norm_num) (fun m => by change (0 : ℚ) < (denom m : ℚ); exact_mod_cast denom_pos m) hp hprice
  · exact (div_le_iff₀ h64).mp (zero_moves_le data true rfl)
  · exact fun m => (div_le_iff₀ h64).mp (ray_le_of_integers m (hchecks m))

private def refs (x : FlipPattern) : Array ℤ :=
  match x.val with
  | 0 => #[0, 0, 0, 0, 0]
  | 1 => #[-12, -4, 0, 4, 12]
  | 2 => #[-4, 0, 4, 12, -12]
  | 3 => #[-16, -4, 4, 16, 0]
  | 4 => #[0, 4, 12, -12, -4]
  | 5 => #[-12, 0, 12, -8, 8]
  | 6 => #[-4, 4, 16, 0, -16]
  | 7 => #[-16, 0, 16, 4, -4]
  | 8 => #[4, 12, -12, -4, 0]
  | 9 => #[-8, 8, -12, 0, 12]
  | 10 => #[0, 12, -8, 8, -12]
  | 11 => #[-12, 8, -8, 12, 0]
  | 12 => #[4, 16, 0, -16, -4]
  | 13 => #[-8, 12, 0, -12, 8]
  | 14 => #[0, 16, 4, -4, -16]
  | 15 => #[-12, 12, 4, 0, -4]
  | 16 => #[12, -12, -4, 0, 4]
  | 17 => #[0, -16, -4, 4, 16]
  | 18 => #[8, -12, 0, 12, -8]
  | 19 => #[-4, -16, 0, 16, 4]
  | 20 => #[12, -8, 8, -12, 0]
  | 21 => #[0, -12, 8, -8, 12]
  | 22 => #[8, -8, 12, 0, -12]
  | 23 => #[-4, -12, 12, 4, 0]
  | 24 => #[16, 0, -16, -4, 4]
  | 25 => #[4, -4, -16, 0, 16]
  | 26 => #[12, 0, -12, 8, -8]
  | 27 => #[0, -4, -12, 12, 4]
  | 28 => #[16, 4, -4, -16, 0]
  | 29 => #[4, 0, -4, -12, 12]
  | 30 => #[12, 4, 0, -4, -12]
  | _ => #[0, 0, 0, 0, 0]


private def cached (z : FlipPattern) (i : Head) : ℤ := (refs z)[i.val]!

private theorem checked_ref : ∀ z i, referenceInt z i = cached z i := by decide +kernel

private def max5 (f : Head → ℤ) : ℤ :=
  max (max (f 0) (f 1)) (max (f 2) (max (f 3) (f 4)))

private theorem le_max5 (f : Head → ℤ) (i : Head) : f i ≤ max5 f := by
  fin_cases i <;> simp [max5]

private def heads (m : Move) (z : FlipPattern) (i : Head) : ℤ :=
  cached z i * denom m + 32 * (wordSign m.1 i * jump m z)

private def hi (m : Move) (z : FlipPattern) : ℤ := max5 (heads m z)
private def lo (m : Move) (z : FlipPattern) : ℤ := -max5 (fun i => -heads m z i)

private def upper (m : Move) (z : FlipPattern) : ℤ :=
  max (hi m z - lo m z) (max (max (hi m z) (-lo m z) + scaledAway m z + 2 * denom m)
    (2 * scaledAway m z + 2 * denom m))

private theorem head_bounds (m : Move) (z : FlipPattern) (i : Head) :
    lo m z ≤ scaledHead m z i ∧ scaledHead m z i ≤ hi m z := by
  have e : scaledHead m z i = heads m z i := by simp only [heads, scaledHead, checked_ref]
  rw [e]
  exact ⟨by simpa [lo] using neg_le_neg (le_max5 (fun j => -heads m z j) i), le_max5 _ i⟩

private theorem cap_le_upper (m : Move) (z : FlipPattern) : cap m z ≤ upper m z := by
  apply Finset.sup'_le
  intro k _
  cases k with
  | heads i j => exact le_max_of_le_left (sub_le_sub (head_bounds m z i).2 (head_bounds m z j).1)
  | headOutside i b =>
    apply le_max_of_le_right
    apply le_max_of_le_left
    cases b
    · exact add_le_add_right (add_le_add_right
        ((neg_le_neg (head_bounds m z i).1).trans (le_max_right _ _)) _) _
    · exact add_le_add_right (add_le_add_right ((head_bounds m z i).2.trans (le_max_left _ _)) _) _
  | outsiders => exact le_max_of_le_right (le_max_right _ _)

set_option maxHeartbeats 0 in
set_option maxRecDepth 32768 in
private theorem checked_axes : ∀ (x : FlipPattern) (mode : Mode),
    5 * (∑ z : FlipPattern, upper (x,mode) z) ≤ 4096 * denom (x,mode) := by
  intro x
  fin_cases x <;> decide +kernel

theorem mean_bound (p : Move → ℚ) (hp : ∀ m, 0 ≤ p m)
    (hprice : ∑ m, (denom m : ℚ) * p m ≤ 1) : data.meanHalfRange p ≤ 2/5 := by
  apply mean_of_axes p hp hprice
  intro m
  exact (mul_le_mul_of_nonneg_left (sum_le_sum fun z _ => cap_le_upper m z)
    (by decide : (0 : ℤ) ≤ 5)).trans (checked_axes m.1 m.2)

end Levine.FiveHats.Paired.Second
