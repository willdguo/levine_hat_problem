import Levine.Triangle
import Mathlib.Algebra.BigOperators.Field

/-! The spectral cost of splitting the correct-label measure into
heavy, selected light, and residual labels. -/

namespace Levine.Triangle

open Finset
open scoped BigOperators

noncomputable def unitCost (w : ℝ) := w * (1 + Real.log (1/(4*w)))

private theorem cost_nonneg {w : ℝ} (hw : 0 ≤ w) (hW : w ≤ 1/4) : 0 ≤ unitCost w := by
  rcases eq_or_lt_of_le hw with h | h
  · simp [← h, unitCost]
  · have hlog : 0 ≤ Real.log (1/(4*w)) :=
      Real.log_nonneg ((one_le_div (by positivity : 0 < 4*w)).mpr (by linarith))
    unfold unitCost
    positivity

theorem unitCost_le_quarter {w : ℝ} (hw : 0 ≤ w) : unitCost w ≤ 1/4 := by
  rcases eq_or_lt_of_le hw with h | h
  · simp [← h, unitCost]
  · have hu := Real.log_le_sub_one_of_pos (by positivity : (0 : ℝ) < 1/(4*w))
    have h' := mul_le_mul_of_nonneg_left hu hw
    have he : w * (1/(4*w)) = 1/4 := by field_simp
    unfold unitCost
    nlinarith

/-- The elementary logarithm tangent proves monotonicity on the whole
probability interval, including the zero-weight endpoint. -/
theorem unitCost_mono {v w : ℝ} (hv : 0 ≤ v) (hvw : v ≤ w) (hw : w ≤ 1/4) :
    unitCost v ≤ unitCost w := by
  rcases eq_or_lt_of_le hv with h | h
  · simpa [← h, unitCost] using cost_nonneg (hv.trans hvw) hw
  · have wpos : 0 < w := lt_of_lt_of_le h hvw
    have id : Real.log (1/(4*v)) = Real.log (1/(4*w)) + Real.log (w/v) := by
      rw [← Real.log_mul (by positivity : (1/(4*w) : ℝ) ≠ 0) (by positivity : (w/v : ℝ) ≠ 0)]
      congr 1
      field_simp
    have ht := mul_le_mul_of_nonneg_left (Real.log_le_sub_one_of_pos (div_pos wpos h)) hv
    have hcancel : v*(w/v) = w := by field_simp
    have hlog : 0 ≤ Real.log (1/(4*w)) :=
      Real.log_nonneg ((one_le_div (by positivity : 0 < 4*w)).mpr (by linarith))
    have hcomp := mul_le_mul_of_nonneg_right hvw hlog
    unfold unitCost
    rw [id]
    nlinarith

private theorem small_cost : 2*unitCost (13/640) < 1/4 := by
  have he : (2 : ℝ) ≤ Real.exp 1 := by linarith [Real.add_one_le_exp 1]
  have h₅ := pow_le_pow_left₀ (by norm_num : (0 : ℝ) ≤ 2) he 5
  have hexp : (Real.exp 1)^5 = Real.exp 5 := by
    rw [← Real.exp_nat_mul]; norm_num
  rw [hexp] at h₅
  have hlog : Real.log (1/(4*(13/640 : ℝ))) ≤ 5 := by
    apply (Real.log_le_iff_le_exp (by norm_num)).mpr
    norm_num at h₅ ⊢
    linarith
  unfold unitCost
  linarith

/-- Charging the first u units of a selected light label at unitCost u
and its remainder at 1/4 covers its full spectral cost. -/
theorem selected_charge {u w : ℝ} (hu : 0 ≤ u) (huw : u ≤ w) (hw : w ≤ 13/640) :
    w*unitCost w ≤ u*unitCost u + (w-u)/4 := by
  rcases eq_or_lt_of_le hu with h | h
  · rw [← h]
    simp only [zero_mul, zero_add, sub_zero]
    have H := mul_le_mul_of_nonneg_left (unitCost_le_quarter (hu.trans huw)) (hu.trans huw)
    linarith
  · have wpos := lt_of_lt_of_le h huw
    have hlog : Real.log (1/(4*w)) ≤ Real.log (1/(4*u)) :=
      Real.log_le_log (by positivity : (0 : ℝ) < 1/(4*w))
      ((div_le_div_iff₀ (by positivity : 0 < 4*w) (by positivity : 0 < 4*u)).mpr (by linarith))
    have diff : w*unitCost w-u*unitCost u ≤ (w-u)*(w+u)*(1+Real.log (1/(4*w))) := by
      have hh := mul_le_mul_of_nonneg_left hlog (sq_nonneg u)
      unfold unitCost
      nlinarith
    have hln : 0 ≤ Real.log (1/(4*w)) :=
      Real.log_nonneg ((one_le_div (by positivity : 0 < 4*w)).mpr (by linarith))
    have hb := unitCost_mono wpos.le hw (by norm_num)
    have hu' : (w+u)*(1+Real.log (1/(4*w))) ≤ 1/4 := by
      have hh := mul_le_mul_of_nonneg_right (show w+u ≤ 2*w by linarith)
        (show 0 ≤ 1+Real.log (1/(4*w)) by linarith)
      have h' : (w+u)*(1+Real.log (1/(4*w))) ≤ 2*unitCost w := by
        simpa only [unitCost, mul_assoc] using hh
      linarith [small_cost]
    have hh := mul_le_mul_of_nonneg_left hu' (sub_nonneg.mpr huw)
    linarith

/-- Sum the charge over the actual labels. The reserve is r+mu because
each selected light contributes u and each other light contributes its
entire remaining weight. -/
theorem total_spectral_charge {ι : Type*} [Fintype ι] [DecidableEq ι]
    (light : Finset ι) (w : ι → ℝ) {u : ℝ} (hu : 0 ≤ u) (hU : u ≤ 1/4)
    (hw : ∀ j, 0 ≤ w j) (hL : ∀ j ∈ light, w j ≤ 13/640) :
    let reserve := ∑ j, if j ∈ light then min (w j) u else 0
    (∑ j, w j*unitCost (w j)) ≤ (∑ j, w j)/4 - (1/4-unitCost u)*reserve := by
  let z (j : ι) := if j ∈ light then min (w j) u else 0
  have each (j : ι) : w j*unitCost (w j) ≤ w j/4-(1/4-unitCost u)*z j := by
    by_cases hj : j ∈ light
    · rcases le_total (w j) u with h | h
      · simp only [z, if_pos hj, min_eq_left h]
        have H := mul_le_mul_of_nonneg_left (unitCost_mono (hw j) h hU) (hw j)
        linarith
      · simp only [z, if_pos hj, min_eq_right h]
        linarith [selected_charge hu h (hL j hj)]
    · simp only [z, if_neg hj, mul_zero, sub_zero]
      have H := mul_le_mul_of_nonneg_left (unitCost_le_quarter (hw j)) (hw j)
      linarith
  have H := Finset.sum_le_sum (s := (Finset.univ : Finset ι)) (fun j _ => each j)
  simpa only [Finset.sum_sub_distrib, ← Finset.sum_div, ← Finset.mul_sum, z] using H

noncomputable def residualCap (η u : ℝ) :=
  (39/400+7*η/20-η^2)/(1/4-unitCost u)

/-- If the simple spectral alternative fails then the reserve obeys
the strict bound used in the exterior calculation. -/
theorem reserve_lt_cap {w U η u reserve energy : ℝ}
    (hu : 0 ≤ u) (hU : u ≤ 13/640) (hη : η < 3/10)
    (henergy : 0 ≤ energy) (hspectral : w ≤ U/4+η+Real.sqrt energy)
    (charge : energy ≤ (3/4-η)/4-(1/4-unitCost u)*reserve)
    (notSmall : 3/10 + U/4 < w) : reserve < residualCap η u := by
  have hc := unitCost_mono hu hU (by norm_num)
  have hden : 0 < 1/4-unitCost u := by linarith [small_cost]
  have hs : 3/10-η < Real.sqrt energy := by linarith
  have hs₂ := mul_self_lt_mul_self (show 0 ≤ 3/10-η by linarith) hs
  unfold residualCap
  apply (lt_div_iff₀ hden).mpr
  nlinarith [Real.sq_sqrt henergy]

end Levine.Triangle
