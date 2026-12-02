import Levine.TriangleBudget
import Levine.TriangleExterior
import Levine.TriangleInterpolation
import Mathlib.Analysis.Complex.ExponentialBounds

/-! Rigorous endpoint enclosures for the triangle balance. Finite
rational checks can bound the logarithms, powers and square roots;
these lemmas apply those checks to every real point of a box. -/

namespace Levine.Triangle

private theorem H_monotone {x y v V : ℝ} (hxy : x ≤ y) (hv : 0 ≤ v) (hvV : v ≤ V) :
    H x v ≤ H y V := by
  have hs : -y ≤ Real.sqrt (y^2+v) := by
    calc
      _ ≤ |y| := neg_le_abs _
      _ = Real.sqrt (y^2) := (Real.sqrt_sq_eq_abs _).symm
      _ ≤ _ := Real.sqrt_le_sqrt (by linarith)
  have hh : Real.sqrt (x^2+v) ≤ (y-x)+Real.sqrt (y^2+v) := by
    apply (Real.sqrt_le_iff).mpr
    constructor
    · linarith [Real.sqrt_nonneg (y^2+v)]
    · have h := mul_nonneg (sub_nonneg.mpr hxy) (show 0 ≤ Real.sqrt (y^2+v)+y by linarith)
      nlinarith [Real.sq_sqrt (show 0 ≤ y^2+v by positivity)]
  have hV := Real.sqrt_le_sqrt (show y^2+v ≤ y^2+V by linarith)
  unfold H
  linarith

/-- The lower enclosure of J over a rectangular endpoint box. -/
theorem discount_enclosure {loη hiη loR hiR hiU η r u S₀ S₁ : ℝ}
    (hη : loη ≤ η) (hη' : η ≤ hiη) (hr : loR ≤ r) (hr' : r ≤ hiR)
    (hu : 0 ≤ u) (hr₀ : 0 ≤ r) (hu' : u ≤ hiU)
    (h₀ : 0 ≤ S₀) (h₁ : 0 ≤ S₁)
    (s₀ : (hiR/2-1/16)^2+hiU*hiR/4 ≤ S₀^2)
    (s₁ : (hiR/2-1/16+hiη)^2+hiU*hiR/4 ≤ S₁^2) :
    2*(loR+loη)-2*(hiR/2-1/16+S₀)-8*(hiR/2-1/16+hiη+S₁) ≤ discount r η u := by
  have var₀ : 0 ≤ u*r/4 := by positivity
  have var : u*r/4 ≤ hiU*hiR/4 := by
    have h := mul_le_mul hu' hr' hr₀ (hu.trans hu')
    linarith
  have A := H_monotone (show r/2-1/16 ≤ hiR/2-1/16 by linarith) var₀ var
  have B := H_monotone (show r/2-1/16+η ≤ hiR/2-1/16+hiη by linarith) var₀ var
  have r₀ := (Real.sqrt_le_iff).mpr ⟨h₀,s₀⟩
  have r₁ := (Real.sqrt_le_iff).mpr ⟨h₁,s₁⟩
  unfold discount H at *
  linarith

/-- Endpoint upper estimate for the reserve, using any rational upper
bound f on unitCost at the right endpoint of the weight interval. -/
theorem residual_enclosure {η hiη u hiU f : ℝ} (hη₀ : 0 ≤ η) (hη : η ≤ hiη)
    (hη' : hiη ≤ 3/80) (hu : 0 ≤ u) (hu' : u ≤ hiU) (hU : hiU ≤ 1/4)
    (hf : unitCost hiU ≤ f) (hf' : f < 1/4) :
    residualCap η u ≤ (39/400+7*hiη/20-hiη^2)/(1/4-f) := by
  have h := (unitCost_mono hu hu' hU).trans hf
  have d : 0 < 1/4-unitCost u := by linarith
  have D : 0 < 1/4-f := by linarith
  have N : 0 ≤ 39/400+7*η/20-η^2 := by
    nlinarith [mul_nonneg hη₀ (show 0 ≤ 7/20-η by linarith)]
  have n : 39/400+7*η/20-η^2 ≤ 39/400+7*hiη/20-hiη^2 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hη) (show 0 ≤ 7/20-η-hiη by linarith)]
  unfold residualCap
  exact div_le_div₀ (N.trans n) n D (by linarith)

theorem power_bound {pw : ℝ} (k : ℤ) (hpw : 0 ≤ pw) (h : (2:ℝ)^k ≤ pw^64) :
    (2:ℝ)^((k:ℝ)/64) ≤ pw := by
  apply le_of_pow_le_pow_left₀ (by decide : 64 ≠ 0) hpw
  have e : ((2:ℝ)^((k:ℝ)/64))^64 = (2:ℝ)^k := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num : (0:ℝ) ≤ 2)]
    norm_num
  rwa [e]

theorem numerical_prefactor : 1/(Real.exp 1*Real.log 2) ≤ (8:ℝ)/15 := by
  have hl : (0:ℝ) < Real.log 2 := Real.log_pos (by norm_num)
  have h := mul_le_mul Real.exp_one_gt_d9.le Real.log_two_gt_d9.le
    (by norm_num) (Real.exp_pos _).le
  apply (div_le_iff₀ (mul_pos (Real.exp_pos _) hl)).mpr
  linarith

noncomputable def logPrice (a : ℝ) := Real.log (1+Real.exp (-a*Real.log 2))/Real.log 2

private theorem exteriorPrice_as_pow (s cap r u a : ℝ) :
    exteriorPrice s cap r u a = (32*u)/(13*Real.exp 1*a*Real.log 2) *
      (2:ℝ)^((a*s+cap*logPrice a-r)/u) := by
  rw [exteriorPrice, Real.rpow_def_of_pos (by norm_num : (0:ℝ)<2)]
  congr 2
  unfold logPrice
  have hl : Real.log 2 ≠ 0 := ne_of_gt (Real.log_pos (by norm_num))
  by_cases hz : u = 0
  · simp [hz]
  · field_simp

/-- A rational upper bound pw for the endpoint power applies to every
real u and eta in the box, including boxes with left endpoint zero.
The two linear tests on z implement the change of denominator sign. -/
theorem price_enclosure {s S cap C r loR u loU hiU a L z pw : ℝ}
    (hS : s ≤ S) (hC : cap ≤ C) (hC₀ : 0 ≤ C) (hr : loR ≤ r)
    (hu : 0 < u) (hv : loU ≤ u) (hw : u ≤ hiU)
    (ha : 0 < a) (hL : logPrice a ≤ L)
    (h₀ : a*S+C*L-loR ≤ loU*z) (h₁ : a*S+C*L-loR ≤ hiU*z)
    (hpow : (2:ℝ)^z ≤ pw) :
    exteriorPrice s cap r u a ≤ (32/13)*hiU*(8/15)/a*pw := by
  have hl : (0:ℝ)<Real.log 2 := Real.log_pos (by norm_num)
  have hp : 0 ≤ logPrice a := by
    unfold logPrice
    apply div_nonneg _ hl.le
    apply Real.log_nonneg
    linarith [Real.exp_pos (-a*Real.log 2)]
  have he : (a*s+cap*logPrice a-r)/u ≤ z := by
    apply (div_le_iff₀ hu).mpr
    have H := mul_le_mul hC hL hp hC₀
    have S' := mul_le_mul_of_nonneg_left hS ha.le
    rcases le_total 0 z with h | h
    · linarith [mul_le_mul_of_nonneg_right hv h]
    · linarith [mul_le_mul_of_nonpos_right hw h]
  have hbase := (Real.rpow_le_rpow_of_exponent_le (by norm_num : (1:ℝ) ≤ 2) he).trans hpow
  have fp : (32*u)/(13*Real.exp 1*a*Real.log 2) ≤ (32/13)*hiU*(8/15)/a := by
    have H := mul_le_mul hw numerical_prefactor
      (by positivity : (0:ℝ) ≤ 1/(Real.exp 1*Real.log 2)) (hu.le.trans hw)
    have H' := mul_le_mul_of_nonneg_left H (show 0 ≤ (32/13)/a by positivity)
    convert H' using 1 <;> ring
  rw [exteriorPrice_as_pow]
  have hiPos : 0 < hiU := hu.trans_le hw
  exact mul_le_mul fp hbase (Real.rpow_nonneg (by norm_num) _) (by positivity)

end Levine.Triangle
