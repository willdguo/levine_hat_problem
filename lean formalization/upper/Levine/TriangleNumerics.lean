import Levine.TriangleArithmetic
import Levine.TriangleExterior
import Levine.TriangleBudget
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Tactic.FinCases

/-! Rational witnesses for the logarithmic quantities in the triangle
balance. A positive exponential Taylor polynomial supplies a one-sided
check in rational arithmetic. -/

namespace Levine.Triangle.Numerics

open Finset

theorem expPoly_le {x : ℚ} (hx : 0 ≤ x) : (expPoly x : ℝ) ≤ Real.exp (x : ℝ) := by
  have h := Real.sum_le_exp_of_nonneg (show (0:ℝ) ≤ (x:ℝ) by exact_mod_cast hx) 12
  simpa only [expPoly, Rat.cast_sum, Rat.cast_div, Rat.cast_pow, Rat.cast_natCast] using h

private theorem log_two_upper : Real.log 2 ≤ (lnTwoUpper : ℝ) := by
  norm_num [lnTwoUpper]
  linarith [Real.log_two_lt_d9]

private theorem log_two_lower : (lnTwoLower : ℝ) ≤ Real.log 2 := by
  norm_num [lnTwoLower]
  linarith [Real.log_two_gt_d9]

/-- If the mantissa of 1/(4w) is below a finite positive exponential
polynomial, k log 2 + m bounds its complete logarithm. -/
theorem cost_witness {w m : ℚ} (k : ℕ) (hw : 0 < w) (hm : 0 ≤ m)
    (bound : 1 ≤ 4*w*(2:ℚ)^k*expPoly m) :
    unitCost (w:ℝ) ≤ (estimateCost w k m : ℝ) := by
  have wp : (0:ℝ) < w := by exact_mod_cast hw
  have hb : (1:ℝ) ≤ 4*(w:ℝ)*(2:ℝ)^k*(expPoly m:ℝ) := by exact_mod_cast bound
  have hsum := mul_le_mul_of_nonneg_left (expPoly_le hm) (show 0 ≤ (4*(w:ℝ)*(2:ℝ)^k) by positivity)
  have he : 1/(4*(w:ℝ)) ≤ (2:ℝ)^k*Real.exp (m:ℝ) := by
    apply (div_le_iff₀ (by positivity)).mpr
    linarith
  have hl := Real.log_le_log (show 0 < 1/(4*(w:ℝ)) by positivity) he
  rw [Real.log_mul (by positivity) (Real.exp_ne_zero _), Real.log_pow, Real.log_exp] at hl
  have h₂ := mul_le_mul_of_nonneg_left log_two_upper (show 0 ≤ (k:ℝ) by positivity)
  have h₃ := mul_le_mul_of_nonneg_left (show 1+Real.log (1/(4*(w:ℝ))) ≤
      1+(k:ℝ)*(lnTwoUpper:ℝ)+(m:ℝ) by linarith) wp.le
  simpa only [unitCost, estimateCost, Rat.cast_mul, Rat.cast_add, Rat.cast_one, Rat.cast_natCast] using h₃

private theorem price_arithmetic :
    ∀ a : Fin 3, 0 ≤ priceLogUpper a ∧
      1+1/(2:ℚ)^(priceNat a) ≤ expPoly (priceLogUpper a*lnTwoLower) := by decide +kernel

/-- An upper bound for the base-two logarithm of 1+2^(-a) at each of
the three integer prices used by the cover. -/
theorem price_log_upper (a : Fin 3) :
    Real.log (1+Real.exp (-(priceNat a:ℝ)*Real.log 2))/Real.log 2 ≤ (priceLogUpper a:ℝ) := by
  obtain ⟨hh, he⟩ := price_arithmetic a
  have h₀ : (0:ℝ) ≤ (priceLogUpper a:ℝ) := by exact_mod_cast hh
  have h₁ : (1:ℝ)+1/(2:ℝ)^(priceNat a) ≤ (expPoly (priceLogUpper a*lnTwoLower):ℝ) := by
    have hc : ((1+1/(2:ℚ)^(priceNat a):ℚ):ℝ) ≤ (expPoly (priceLogUpper a*lnTwoLower):ℝ) :=
      Rat.cast_le.mpr he
    push_cast at hc
    exact hc
  have hp := expPoly_le (x:=priceLogUpper a*lnTwoLower) (mul_nonneg hh (by norm_num [lnTwoLower]))
  have hr := Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left log_two_lower h₀)
  apply (div_le_iff₀ (Real.log_pos (by norm_num : (1:ℝ)<2))).mpr
  apply (Real.log_le_iff_le_exp (by positivity)).mpr
  rw [neg_mul, Real.exp_neg, Real.exp_nat_mul, Real.exp_log (by norm_num : (0:ℝ)<2), ← one_div]
  push_cast at hp
  exact h₁.trans (hp.trans hr)

end Levine.Triangle.Numerics
