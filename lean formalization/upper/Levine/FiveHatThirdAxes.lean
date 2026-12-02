import Levine.FiveHatThirdData

/-! The movement cost is a reciprocal intercept. We check the five
visible signed scores against both a hidden hat and another visible hat. -/

namespace Levine.FiveHats.Third

open Distinct (Mode Move)
open Finset
open scoped BigOperators

def jump (t : Template) (m : Move) (z : FlipPattern) : ℤ :=
  if mixed m.1 then Distinct.selectedPhase z m.2 - wordSign z (cell t m.1) else 0

def model (t : Template) : Moves Move where
  reference z i := (referenceInt t z i : ℚ)/32
  change z i m := (wordSign m.1 i * jump t m z : ℤ)
  outside z m := (|jump t m z| : ℤ)

def scaledHead (t : Template) (m : Move) (z : FlipPattern) (i : Head) : ℤ :=
  referenceInt t z i * denom t m + 32 * (wordSign m.1 i * jump t m z)

def scaledAway (t : Template) (m : Move) (z : FlipPattern) : ℤ := 32 * |jump t m z|

def numerator (t : Template) (m : Move) (z : FlipPattern) : ContrastKind → ℤ
  | .heads i k => scaledHead t m z i - scaledHead t m z k
  | .headOutside i true => scaledHead t m z i + scaledAway t m z + 2 * denom t m
  | .headOutside i false => -scaledHead t m z i + scaledAway t m z + 2 * denom t m
  | .outsiders => 2 * scaledAway t m z + 2 * denom t m

theorem reference_eq (t : Template) (z : FlipPattern) (i : Head) :
    (model t).reference z i = (referenceInt t z i : ℚ) / 32 := rfl

theorem axis_value (t : Template) (m : Move) (z : FlipPattern) (k : ContrastKind) :
    contrast (model t).base (model t).slope (singleMove m (1 / (denom t m : ℚ))) z k =
      (numerator t m z k : ℚ) / (32 * (denom t m : ℚ)) := by
  rw [Moves.contrast_eq]
  simp only [singleMove, mul_ite, mul_zero, Finset.sum_ite_eq', mem_univ,
    ↓reduceIte, reference_eq]
  have hd : (denom t m : ℚ) ≠ 0 := by exact_mod_cast (denom_pos t m).ne'
  cases k with
  | heads i k =>
    simp [model, numerator, scaledHead, contrastValue]
    field_simp [hd]
  | headOutside i b =>
    cases b <;> simp [model, numerator, scaledHead, scaledAway, contrastValue]
      <;> field_simp [hd] <;> ring
  | outsiders =>
    simp [model, numerator, scaledAway, contrastValue]
    field_simp [hd]
    ring

def maxFive (h : Head → ℤ) : ℤ := max (max (h 0) (h 1)) (max (h 2) (max (h 3) (h 4)))

def minFive (h : Head → ℤ) : ℤ := min (min (h 0) (h 1)) (min (h 2) (min (h 3) (h 4)))

private theorem le_maxFive (h : Head → ℤ) (i : Head) : h i ≤ maxFive h := by
  fin_cases i <;> simp [maxFive, le_max_iff]

private theorem minFive_le (h : Head → ℤ) (i : Head) : minFive h ≤ h i := by
  fin_cases i <;> simp [minFive, min_le_iff]

def axisCap (t : Template) (m : Move) (z : FlipPattern) : ℤ :=
  let h := scaledHead t m z
  let top := maxFive h
  let bot := minFive h
  let away := scaledAway t m z
  max (top - bot) (max (max top (-bot) + away + 2*denom t m) (2*away + 2*denom t m))

theorem numerator_le (t : Template) (m : Move) (z : FlipPattern) (k : ContrastKind) :
    numerator t m z k ≤ axisCap t m z := by
  let h := scaledHead t m z
  let d := denom t m
  let a := scaledAway t m z
  change _ ≤ max (maxFive h - minFive h) (max (max (maxFive h) (-minFive h) + a + 2*d) (2*a + 2*d))
  cases k with
  | heads i j =>
    exact (sub_le_sub (le_maxFive h i) (minFive_le h j)).trans (le_max_left _ _)
  | headOutside i b =>
    apply le_trans _ ((le_max_left _ _).trans (le_max_right _ _))
    cases b
    · exact add_le_add_right (add_le_add_right ((neg_le_neg (minFive_le h i)).trans (le_max_right _ _)) a) _
    · exact add_le_add_right (add_le_add_right ((le_maxFive h i).trans (le_max_left _ _)) a) _
  | outsiders => exact (le_max_right _ _).trans (le_max_right _ _)

theorem ray_le_of_integers (t : Template) (m : Move)
    (h : 5 * (∑ z, axisCap t m z) ≤ 4096 * denom t m) :
    (model t).meanHalfRange (singleMove m (1 / (denom t m : ℚ))) ≤ 2 / 5 := by
  have hd : (0 : ℚ) < denom t m := by exact_mod_cast denom_pos t m
  have hd' : (0 : ℚ) < 32 * (denom t m : ℚ) := by positivity
  apply (div_le_iff₀ (by norm_num : (0 : ℚ) < 64)).mpr
  calc
    _ ≤ ∑ z : FlipPattern, (axisCap t m z : ℚ) / (32 * (denom t m : ℚ)) := by
      unfold sumMax
      apply Finset.sum_le_sum
      intro z _
      apply Finset.sup'_le
      intro k _
      rw [axis_value]
      exact div_le_div_of_nonneg_right
        (by exact_mod_cast numerator_le t m z k) hd'.le
    _ ≤ _ := by
      rw [← Finset.sum_div, ← Int.cast_sum, div_le_iff₀ hd']
      have hrat : (5 : ℚ) * ((∑ z, axisCap t m z : ℤ) : ℚ) ≤ 4096 * (denom t m : ℚ) := by
        exact_mod_cast h
      linarith

private def idle : Move := (0,(0,false))

private theorem idle_jump (t : Template) (z : FlipPattern) : jump t idle z = 0 := rfl

private theorem zero_bound (t : Template)
    (hc : 5*(∑ z, axisCap t idle z) ≤ 4096*denom t idle) :
    (model t).meanHalfRange (fun _ => 0) ≤ 2/5 := by
  have main := ray_le_of_integers t idle hc
  have same (z k) : contrast (model t).base (model t).slope (fun _ => 0) z k =
      contrast (model t).base (model t).slope (singleMove idle (1/(denom t idle : ℚ))) z k := by
    rw [Moves.contrast_eq,Moves.contrast_eq]
    simp [singleMove,mul_ite,model,idle_jump]
  unfold Moves.meanHalfRange sumMax at main ⊢
  simp_rw [same]
  exact main

def AxisRow (t : Template) (x : FlipPattern) : Prop :=
  ∀ j : Mode, 5*(∑ z, axisCap t (x,j) z) ≤ 4096*denom t (x,j)

instance (t : Template) (x : FlipPattern) : Decidable (AxisRow t x) :=
  inferInstanceAs (Decidable (∀ j : Mode, _))

theorem mean_of_axes (t : Template) (p : Move → ℚ) (hp : ∀ j, 0 ≤ p j)
    (hprice : ∑ m, (denom t m : ℚ) * p m ≤ 1)
    (hchecks : ∀ x, AxisRow t x) : (model t).meanHalfRange p ≤ 2/5 := by
  have h64 : (0 : ℚ) < 64 := by norm_num
  apply (div_le_iff₀ h64).mpr
  apply sumMax_le_of_intercepts (model t).base (model t).slope (fun m => (denom t m : ℚ)) p
    1 _ (by norm_num) (fun m => by change (0 : ℚ) < (denom t m : ℚ); exact_mod_cast denom_pos t m) hp hprice
  · exact (div_le_iff₀ h64).mp (zero_bound t (hchecks idle.1 idle.2))
  · exact fun m => (div_le_iff₀ h64).mp (ray_le_of_integers t m (hchecks m.1 m.2))

end Levine.FiveHats.Third
