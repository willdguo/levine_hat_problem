import Levine.Triangle
import Mathlib.Analysis.Convex.SpecificFunctions.Pow

/-! Exponential bound on the exterior mismatch for any finite collection
of independent physical signs and arbitrary nonnegative label weights. -/

namespace Levine.Triangle

open Finset
open scoped BigOperators

/-- Residual weights v ≤ u contribute v/u powers of the same factor.
Weights at least u contribute a whole factor. -/
theorem mismatch_factor {rate u v : ℝ} (hrate : 0 ≤ rate) (hu : 0 < u) (hv : 0 ≤ v) :
    (1 + Real.exp (-rate * v))/2 ≤
      ((1 + Real.exp (-rate * u))/2) ^ (min (v/u) 1) := by
  rcases le_total v u with h | h
  · have hp₀ : 0 ≤ v/u := div_nonneg hv hu.le
    have hp₁ : v/u ≤ 1 := (div_le_one hu).mpr h
    have hc := (Real.concaveOn_rpow hp₀ hp₁).2
      (show (1 : ℝ) ∈ Set.Ici 0 by norm_num) (show Real.exp (-rate*u) ∈ Set.Ici 0 from
        (Real.exp_pos _).le) (show (0 : ℝ) ≤ 1/2 by norm_num)
      (show (0 : ℝ) ≤ 1/2 by norm_num) (show (1/2 : ℝ)+1/2=1 by norm_num)
    simp only [smul_eq_mul, Real.one_rpow, mul_one, ← Real.exp_mul] at hc
    have he : -rate * u * (v / u) = -rate * v := by field_simp
    rw [he] at hc
    rw [min_eq_left hp₁]
    calc
      _ = 1/2 + (1/2) * Real.exp (-rate*v) := by ring
      _ ≤ (1/2 + (1/2) * Real.exp (-rate*u)) ^ (v/u) := hc
      _ = _ := by congr 1; ring
  · rw [min_eq_right ((one_le_div hu).mpr h), Real.rpow_one]
    have hvu := Real.exp_le_exp.mpr (mul_le_mul_of_nonpos_left h (neg_nonpos.mpr hrate))
    linarith

/-- Exact exponential moment of the mass of mismatched fair signs. -/
theorem mismatch_mgf {ι : Type*} [Fintype ι] [DecidableEq ι] (w : ι → ℝ) (rate : ℝ) :
    (𝔼 x : ι → Bool, Real.exp (-rate * mismatchMass w x)) =
      ∏ i, (1 + Real.exp (-rate * w i))/2 := by
  classical
  let f (i : ι) (b : Bool) := Real.exp (-rate * (if b then w i else 0))
  have h (x : ι → Bool) : Real.exp (-rate * mismatchMass w x) = ∏ i, f i (x i) := by
    simp only [mismatchMass, Finset.mul_sum, Real.exp_sum, f]
  have comp (i : ι) : (∑ b : Bool, f i b) = 1 + Real.exp (-rate*w i) := by
    rw [show (Finset.univ : Finset Bool) = {false,true} by decide]
    simp [f]
  simp_rw [Fintype.expect_eq_sum_div_card, h]
  rw [← Fintype.prod_sum f, Fintype.card_fun, Fintype.card_bool,
    Nat.cast_pow, Nat.cast_ofNat, Finset.prod_div_distrib]
  simp_rw [comp]
  simp

/-- Chernoff bound for the exterior hinge at threshold s. The
exponent counts a selected light label once and a residual label in
proportion to its weight. -/
theorem exterior_hinge {ι : Type*} [Fintype ι] [DecidableEq ι] (w : ι → ℝ) (s : ℝ)
    {rate u : ℝ} (hrate : 0 < rate) (hu : 0 < u) (hw : ∀ i, 0 ≤ w i) :
    (𝔼 x, max (s - mismatchMass w x) 0) ≤
      (Real.exp (rate*s-1)/rate) * ((1+Real.exp (-rate*u))/2)^(∑ i, min (w i/u) 1) := by
  let c := Real.exp (rate*s - 1) / rate
  let b := (1+Real.exp (-rate*u))/2
  have p (x : ι → Bool) : max (s-mismatchMass w x) 0 ≤
      c * Real.exp (-rate * mismatchMass w x) := by
    have he : c * Real.exp (-rate * mismatchMass w x) =
        Real.exp (rate*(s-mismatchMass w x)-1)/rate := by
      dsimp only [c]
      rw [div_mul_eq_mul_div, ← Real.exp_add]
      congr 2
      ring
    rw [he]
    apply max_le
    · apply (le_div_iff₀ hrate).mpr
      linarith [Real.add_one_le_exp (rate*(s-mismatchMass w x)-1)]
    · positivity
  have hp := Finset.expect_le_expect (s := (Finset.univ : Finset (ι → Bool))) (fun x _ => p x)
  rw [← Finset.mul_expect, mismatch_mgf] at hp
  have hb : 0 < b := by dsimp only [b]; positivity
  have hm : (∏ i, (1+Real.exp (-rate*w i))/2) ≤ b ^ (∑ i, min (w i/u) 1) := by
    rw [Real.rpow_sum_of_pos hb]
    exact Finset.prod_le_prod (fun i _ => by positivity) (fun i _ => mismatch_factor hrate.le hu (hw i))
  exact hp.trans (mul_le_mul_of_nonneg_left hm (by dsimp only [c]; positivity))

/-- The interval price in natural logarithms. This expression is the
stated base-two price after changing the base of the exponential. -/
noncomputable def exteriorPrice (s cap r u a : ℝ) :=
  (32*u)/(13*Real.exp 1*a*Real.log 2) *
    Real.exp ((a*s*Real.log 2+cap*Real.log (1+Real.exp (-a*Real.log 2))-r*Real.log 2)/u)

/-- After dividing by the agreement probability, the selected light
hats contribute the factor 2^m. The reserve bound then gives the
stated price for any positive exponential parameter a. -/
theorem exterior_price {ι : Type*} [Fintype ι] [DecidableEq ι] (w : ι → ℝ)
    (m : ℕ) {r s u a cap : ℝ} (hu : 0 < u) (ha : 0 < a) (hw : ∀ i, 0 ≤ w i)
    (reserve : (∑ i, min (w i/u) 1) = m+r/u) (hcap : m*u+r ≤ cap) :
    (32/13)*(2:ℝ)^m*(𝔼 x, max (s-mismatchMass w x) 0) ≤ exteriorPrice s cap r u a := by
  have lpos : 0 < Real.log 2 := Real.log_pos (by norm_num)
  let rate := a*Real.log 2/u
  have hrate : 0 < rate := by dsimp only [rate]; positivity
  let b := 1+Real.exp (-a*Real.log 2)
  have hb : 0 < b := by dsimp only [b]; positivity
  have hlb : 0 ≤ Real.log b :=
    Real.log_nonneg (by dsimp only [b]; linarith [Real.exp_pos (-a*Real.log 2)])
  have M : (2:ℝ)^m = Real.exp ((m:ℝ)*Real.log 2) := by
    rw [Real.exp_nat_mul, Real.exp_log (by norm_num : (0 : ℝ) < 2)]
  have R : -rate*u = -a*Real.log 2 := by dsimp only [rate]; field_simp
  have H := exterior_hinge w s hrate hu hw
  rw [reserve, R] at H
  have B : (0:ℝ) < b/2 := by positivity
  change _ ≤ Real.exp (rate*s-1)/rate * (b/2)^((m:ℝ)+r/u) at H
  rw [Real.rpow_def_of_pos B, Real.log_div hb.ne' (by norm_num)] at H
  have HE : (Real.log b-Real.log 2)*((m:ℝ)+r/u)+(m:ℝ)*Real.log 2+rate*s ≤
      (a*s*Real.log 2+cap*Real.log b-r*Real.log 2)/u := by
    apply (le_div_iff₀ hu).mpr
    have id : ((Real.log b-Real.log 2)*((m:ℝ)+r/u)+(m:ℝ)*Real.log 2+rate*s)*u =
        ((m:ℝ)*u+r)*Real.log b+a*s*Real.log 2-r*Real.log 2 := by
      dsimp only [rate]
      field_simp
      ring
    rw [id]
    have h := mul_le_mul_of_nonneg_right hcap hlb
    linarith
  calc
    _ ≤ (32/13)*(2:ℝ)^m*(Real.exp (rate*s-1)/rate *
        Real.exp ((Real.log b-Real.log 2)*((m:ℝ)+r/u))) :=
      mul_le_mul_of_nonneg_left H (by positivity)
    _ = (32*u)/(13*Real.exp 1*a*Real.log 2) *
        Real.exp ((Real.log b-Real.log 2)*((m:ℝ)+r/u)+(m:ℝ)*Real.log 2+rate*s) := by
      rw [M, Real.exp_sub, Real.exp_add, Real.exp_add]
      dsimp only [rate]
      simp only [div_eq_mul_inv, mul_inv_rev, inv_inv]
      ring
    _ ≤ _ := mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr HE) (by positivity)

end Levine.Triangle
