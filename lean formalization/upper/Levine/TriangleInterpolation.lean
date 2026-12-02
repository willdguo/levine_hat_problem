import Levine.Triangle
import Mathlib.Analysis.Complex.Norm
import Mathlib.Analysis.Convex.SpecificFunctions.Basic

/-! Passing from endpoint checks to every real residual mass. The two
square roots are norms of affine functions with values in the plane. -/

namespace Levine.Triangle

private theorem hinge_chord {p q x y c u : ℝ} (hp : 0 ≤ p) (hq : 0 ≤ q) (hpq : p+q=1)
    (hd : 0 ≤ c^2-(c+u/4)^2) :
    H ((p*x+q*y)/2+c) (u*(p*x+q*y)/4) ≤
      p*H (x/2+c) (u*x/4) + q*H (y/2+c) (u*y/4) := by
  let d := c^2-(c+u/4)^2
  let z (r : ℝ) : ℂ := ⟨r/2+c+u/4, Real.sqrt d⟩
  have sqd : Real.sqrt d ^ 2 = d := Real.sq_sqrt hd
  have eval (r : ℝ) : ‖z r‖ = Real.sqrt ((r/2+c)^2+u*r/4) := by
    rw [Complex.norm_eq_sqrt_sq_add_sq]
    change Real.sqrt ((r/2+c+u/4)^2+(Real.sqrt d)^2) = _
    rw [sqd]
    dsimp only [d]
    congr 1
    ring
  have lin : z (p*x+q*y) = p • z x + q • z y := by
    apply Complex.ext
    · simp only [Complex.add_re, Complex.smul_re, smul_eq_mul, z]
      linear_combination -(c+u/4)*hpq
    · simp only [Complex.add_im, Complex.smul_im, smul_eq_mul, z]
      linear_combination -(Real.sqrt d)*hpq
  have normBound : ‖z (p*x+q*y)‖ ≤ p*‖z x‖+q*‖z y‖ := by
    rw [lin]
    simpa [norm_smul, Real.norm_eq_abs, abs_of_nonneg hp, abs_of_nonneg hq] using
      norm_add_le (p • z x) (q • z y)
  simp_rw [eval] at normBound
  unfold H
  linarith [show c = p*c+q*c by linear_combination -c*hpq]

private theorem concave_radicand {η u : ℝ} (hη : η ≤ 3/80) (hu : 0 ≤ u) (hU : u ≤ 13/640) :
    (0 ≤ (-1/16 : ℝ)^2-(-1/16+u/4)^2) ∧
      0 ≤ (η-1/16)^2-(η-1/16+u/4)^2 := by
  constructor
  · nlinarith [mul_nonneg hu (show 0 ≤ 1/8-u/4 by linarith)]
  · nlinarith [mul_nonneg hu (show 0 ≤ 1/8-2*η-u/4 by linarith)]

/-- The discount is concave in r throughout the whole parameter domain. -/
theorem discount_chord {p q x y η u : ℝ} (hp : 0 ≤ p) (hq : 0 ≤ q) (hpq : p+q=1)
    (hη : η ≤ 3/80) (hu : 0 ≤ u) (hU : u ≤ 13/640) :
    p*discount x η u + q*discount y η u ≤ discount (p*x+q*y) η u := by
  obtain ⟨h₁,h₂⟩ := concave_radicand hη hu hU
  have first := hinge_chord (x:=x) (y:=y) hp hq hpq h₁
  have second := hinge_chord (x:=x) (y:=y) hp hq hpq h₂
  have same (r : ℝ) : r/2+(η-1/16) = r/2-1/16+η := by ring
  simp_rw [same] at second
  have same' (r : ℝ) : r/2+ -1/16 = r/2-1/16 := by ring
  simp_rw [same'] at first
  have aff : η = p*η+q*η := by linear_combination -η*hpq
  unfold discount
  linarith

private theorem exponential_chord {p q : ℝ} (hp : 0 ≤ p) (hq : 0 ≤ q) (hpq : p+q=1)
    (a b x y : ℝ) :
    Real.exp (a-b*(p*x+q*y)) ≤ p*Real.exp (a-b*x)+q*Real.exp (a-b*y) := by
  have e := convexOn_exp.2 (Set.mem_univ (a-b*x)) (Set.mem_univ (a-b*y)) hp hq hpq
  simp only [smul_eq_mul] at e
  have he : a-b*(p*x+q*y) = p*(a-b*x)+q*(a-b*y) := by linear_combination -a*hpq
  rwa [he]

/-- A common price at both endpoints certifies every real r between them.
The zero price includes the branch with no selected light labels. -/
theorem balance_between_endpoints {a b c lo hi r η u : ℝ} (hc : 0 ≤ c)
    (hη : η ≤ 3/80) (hu : 0 ≤ u) (hU : u ≤ 13/640) (hr : lo ≤ r) (hr' : r ≤ hi)
    (hlo : c*Real.exp (a-b*lo) ≤ discount lo η u)
    (hhi : c*Real.exp (a-b*hi) ≤ discount hi η u) :
    c*Real.exp (a-b*r) ≤ discount r η u := by
  rcases eq_or_lt_of_le (hr.trans hr') with heq | hlt
  · have h : lo = r := le_antisymm hr (hr'.trans heq.ge)
    rwa [← h]
  · let p := (hi-r)/(hi-lo)
    let q := (r-lo)/(hi-lo)
    have den : 0 < hi-lo := sub_pos.mpr hlt
    have hp : 0 ≤ p := div_nonneg (sub_nonneg.mpr hr') den.le
    have hq : 0 ≤ q := div_nonneg (sub_nonneg.mpr hr) den.le
    have hpq : p+q=1 := by dsimp [p,q]; field_simp; ring
    have z : r=p*lo+q*hi := by dsimp [p,q]; field_simp; ring
    have h := exponential_chord hp hq hpq a b lo hi
    have d := discount_chord (x:=lo) (y:=hi) hp hq hpq hη hu hU
    rw [← z] at h d
    have h₀ := mul_le_mul_of_nonneg_left hlo hp
    have h₁ := mul_le_mul_of_nonneg_left hhi hq
    have hex := mul_le_mul_of_nonneg_left h hc
    linarith

end Levine.Triangle
