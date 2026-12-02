import Levine.Finite
import Mathlib.Algebra.Order.BigOperators.Expect
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Series
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Positivity

/-! Estimates for the repeated-triangle case. On a directed mixed
quarter of the input cube two hat signs are fixed. The other signs are
uniform before conditioning on the chosen output label. -/

namespace Levine.Triangle

open Finset
open scoped BigOperators

/-- White and black as real signs. -/
def sign (bit : Bool) : ℝ := if bit then 1 else -1

section ExponentialMoments

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- Factor the exponential moment by summing each of the independent
signs, then use the pointwise hyperbolic-cosine bound. -/
theorem rademacher_mgf (c : ι → ℝ) :
    (𝔼 x : ι → Bool, Real.exp (∑ i, c i * sign (x i))) ≤
      Real.exp ((∑ i, c i ^ 2) / 2) := by
  classical
  have component (i : ι) : (∑ b : Bool, Real.exp (c i * sign b)) = 2 * Real.cosh (c i) := by
    rw [show (Finset.univ : Finset Bool) = {true, false} by decide]
    simp [sign, Real.cosh_eq]
    ring
  have hp : (∑ x : ι → Bool, Real.exp (∑ i, c i * sign (x i))) =
      (2 : ℝ) ^ Fintype.card ι * ∏ i, Real.cosh (c i) := by
    simp_rw [Real.exp_sum]
    rw [← Fintype.prod_sum (fun i b => Real.exp (c i * sign b))]
    simp_rw [component]
    rw [Finset.prod_mul_distrib]
    simp
  rw [Fintype.expect_eq_sum_div_card, hp, Fintype.card_fun, Fintype.card_bool,
    Nat.cast_pow, Nat.cast_ofNat]
  rw [mul_div_cancel_left₀ _ (by positivity : (2 : ℝ) ^ Fintype.card ι ≠ 0)]
  rw [div_eq_mul_inv, Finset.sum_mul, Real.exp_sum]
  exact Finset.prod_le_prod (fun i _ => (Real.cosh_pos _).le)
    (fun i _ => by simpa only [div_eq_mul_inv] using Real.cosh_le_exp_half_sq (c i))

/-- The tangent-line bound for the exponential function, averaged on a
nonempty finite set. -/
theorem exp_mean_le_mean_exp {α : Type*} (s : Finset α) (hs : s.Nonempty) (v : α → ℝ) :
    Real.exp (𝔼 x ∈ s, v x) ≤ 𝔼 x ∈ s, Real.exp (v x) := by
  let m := s.expect v
  have hp (x : α) :
      Real.exp m * ((v x - m) + 1) ≤ Real.exp (v x) := by
    calc
      _ ≤ Real.exp m * Real.exp (v x - m) :=
        mul_le_mul_of_nonneg_left (Real.add_one_le_exp _) (Real.exp_pos _).le
      _ = _ := by rw [← Real.exp_add]; congr 1; ring
  have h := Finset.expect_le_expect (s := s) (fun x _ => hp x)
  rw [← Finset.mul_expect, Finset.expect_add_distrib, Finset.expect_sub_distrib,
    Finset.expect_const hs, Finset.expect_const hs] at h
  simpa [m] using h

/-- The conditional mean vector of independent fair signs on an event
of probability p has squared Euclidean norm at most 2 log(1/p). The
event can be an arbitrary subset of the cube. -/
theorem conditional_sign_moments (s : Finset (ι → Bool)) (hs : s.Nonempty) :
    (∑ i, (𝔼 x ∈ s, sign (x i)) ^ 2) ≤
      2 * Real.log ((Fintype.card (ι → Bool) : ℝ) / s.card) := by
  classical
  let c : ι → ℝ := fun i => s.expect (fun x => sign (x i))
  let v : (ι → Bool) → ℝ := fun x => ∑ i, c i * sign (x i)
  let m := ∑ i, c i ^ 2
  have havg : s.expect v = m := by
    dsimp only [v, m]
    rw [Finset.expect_sum_comm]
    apply Finset.sum_congr rfl
    intro i _
    rw [← Finset.mul_expect]
    exact (sq (c i)).symm
  have jensen := exp_mean_le_mean_exp s hs v
  rw [havg] at jensen
  have hspos : (0 : ℝ) < s.card := Nat.cast_pos.mpr hs.card_pos
  have hnpos : (0 : ℝ) < Fintype.card (ι → Bool) := Nat.cast_pos.mpr Fintype.card_pos
  have hsum : (s.card : ℝ) * Real.exp m ≤
      (Fintype.card (ι → Bool) : ℝ) * Real.exp (m/2) := by
    calc
      _ ≤ (s.card : ℝ) * s.expect (fun x => Real.exp (v x)) :=
        mul_le_mul_of_nonneg_left jensen hspos.le
      _ = ∑ x ∈ s, Real.exp (v x) := Finset.card_mul_expect _ _
      _ ≤ ∑ x : ι → Bool, Real.exp (v x) :=
        Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ s)
          (fun i _ _ => (Real.exp_pos _).le)
      _ = (Fintype.card (ι → Bool) : ℝ) * (𝔼 x, Real.exp (v x)) :=
        (Fintype.card_mul_expect _).symm
      _ ≤ _ := mul_le_mul_of_nonneg_left (rademacher_mgf c) hnpos.le
  have hfac : Real.exp m = Real.exp (m/2) * Real.exp (m/2) := by
    rw [← Real.exp_add]; congr 1; ring
  rw [hfac, ← mul_assoc] at hsum
  have he : Real.exp (m/2) ≤ (Fintype.card (ι → Bool) : ℝ) / s.card :=
    (le_div_iff₀ hspos).mpr (by
      rw [mul_comm]
      exact le_of_mul_le_mul_right hsum (Real.exp_pos _))
  have hl := Real.log_le_log (Real.exp_pos _) he
  rw [Real.log_exp] at hl
  change m ≤ _
  linarith

/-- An output-label event in a directed mixed quarter. The two fixed
coordinate moments have values p and -p. Each free-coordinate moment
is p times its conditional mean on the label event. -/
theorem quarter_column_bound (s : Finset (ι → Bool)) (hs : s.Nonempty)
    (p : ℝ) (hp : p = (s.card : ℝ) / (4 * Fintype.card (ι → Bool))) :
    (p^2 + (-p)^2 + ∑ i, (p * (𝔼 x ∈ s, sign (x i)))^2) / 2 ≤
      p^2 * (1 + Real.log (1 / (4*p))) := by
  have hspos : (0 : ℝ) < s.card := Nat.cast_pos.mpr hs.card_pos
  have hnpos : (0 : ℝ) < Fintype.card (ι → Bool) := Nat.cast_pos.mpr Fintype.card_pos
  have hr : 1 / (4*p) = (Fintype.card (ι → Bool) : ℝ) / s.card := by
    rw [hp]
    field_simp
  rw [hr]
  have he := mul_le_mul_of_nonneg_left (conditional_sign_moments s hs) (sq_nonneg p)
  simp_rw [mul_pow]
  rw [← Finset.mul_sum]
  nlinarith

end ExponentialMoments

@[simp] theorem sign_not (b : Bool) : sign (!b) = -sign b := by
  cases b <;> norm_num [sign]

@[simp] theorem sign_sq (b : Bool) : sign b ^ 2 = 1 := by
  cases b <;> norm_num [sign]

section IndependentSigns

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

private def negateAt (i : ι) : (ι → Bool) ≃ (ι → Bool) where
  toFun x j := if j = i then !(x j) else x j
  invFun x j := if j = i then !(x j) else x j
  left_inv x := by funext j; by_cases h : j = i <;> simp [h]
  right_inv x := by funext j; by_cases h : j = i <;> simp [h]

theorem mean_sign (i : ι) : (𝔼 x : ι → Bool, sign (x i)) = 0 := by
  have he := Fintype.expect_equiv (negateAt i)
    (fun x : ι → Bool => -sign (x i)) (fun x => sign (x i))
    (fun x => by simp [negateAt])
  rw [Finset.expect_neg_distrib] at he
  linarith

theorem mean_sign_mul (i j : ι) :
    (𝔼 x : ι → Bool, sign (x i) * sign (x j)) = if i = j then 1 else 0 := by
  by_cases hij : i = j
  · subst j
    simp [← sq]
  · rw [if_neg hij]
    have he := Fintype.expect_equiv (negateAt i)
      (fun x : ι → Bool => -(sign (x i) * sign (x j))) (fun x => sign (x i) * sign (x j))
      (fun x => by simp [negateAt, Ne.symm hij])
    rw [Finset.expect_neg_distrib] at he
    linarith

/-- The mean squared magnitude of a weighted sum of independent signs. -/
theorem mean_sq_sign_sum (w : ι → ℝ) :
    (𝔼 x : ι → Bool, (∑ i, w i * sign (x i)) ^ 2) = ∑ i, w i ^ 2 := by
  have h (x : ι → Bool) : (∑ i, w i * sign (x i)) ^ 2 =
      ∑ i, ∑ j, (w i * w j) * (sign (x i) * sign (x j)) := by
    rw [sq, Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro i _
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    ring
  simp_rw [h, Finset.expect_sum_comm, ← Finset.mul_expect, mean_sign_mul]
  simp [mul_ite, ← sq]

/-- The two selected coordinates in a score vector are allowed to
depend on all output hats. Its half-range is bounded by its Euclidean
norm divided by the square root of two. -/
theorem mean_selected_half_gap {κ : Type*} [Fintype κ] [DecidableEq κ]
    (a : κ → ι → ℝ) (head tail : (ι → Bool) → κ) :
    (𝔼 y : ι → Bool,
      ((∑ j, a (head y) j * sign (y j)) - (∑ j, a (tail y) j * sign (y j))) / 2)
    ≤ Real.sqrt ((∑ k, ∑ j, (a k j)^2) / 2) := by
  let s (y : ι → Bool) (k : κ) := ∑ j, a k j * sign (y j)
  let d (y : ι → Bool) := (s y (head y) - s y (tail y)) / 2
  have hpoint (y : ι → Bool) : (d y)^2 ≤ (∑ k, (s y k)^2) / 2 := by
    by_cases h : head y = tail y
    · simp [d, h]
      positivity
    · have hpair : (s y (head y))^2 + (s y (tail y))^2 ≤ ∑ k, (s y k)^2 := by
        calc
          _ = ∑ k ∈ ({head y, tail y} : Finset κ), (s y k)^2 := by simp [h]
          _ ≤ _ := Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) (by intros; positivity)
      dsimp only [d]
      nlinarith [sq_nonneg (s y (head y) + s y (tail y))]
  have hvar := Finset.expect_le_expect (s := (Finset.univ : Finset (ι → Bool)))
    (fun y _ => hpoint y)
  rw [← Finset.expect_div, Finset.expect_sum_comm] at hvar
  have H (k : κ) : (𝔼 y, (s y k)^2) = ∑ j, (a k j)^2 := mean_sq_sign_sum (a k)
  simp_rw [H] at hvar
  have hcs := Finset.expect_mul_sq_le_sq_mul_sq Finset.univ d (fun _ => (1 : ℝ))
  simp only [mul_one, one_pow, Fintype.expect_const] at hcs
  exact Real.le_sqrt_of_sq_le (hcs.trans hvar)

end IndependentSigns

noncomputable def H (b v : ℝ) := (b + Real.sqrt (b^2 + v)) / 2

/-- Cauchy--Schwarz applied to the absolute value controls the
positive part from a mean and a bound on the second moment. -/
theorem mean_positivePart_le {Ω : Type*} [Fintype Ω] [Nonempty Ω] (f : Ω → ℝ)
    {b v : ℝ} (hf : (𝔼 x, f x) = b) (hf₂ : (𝔼 x, (f x)^2) ≤ b^2 + v) :
    (𝔼 x, max (f x) 0) ≤ H b v := by
  have hc := Finset.expect_mul_sq_le_sq_mul_sq Finset.univ (fun x => |f x|) (fun _ => (1 : ℝ))
  simp only [mul_one, one_pow, sq_abs, Fintype.expect_const] at hc
  have hs := Real.le_sqrt_of_sq_le (hc.trans hf₂)
  have hplus (x : Ω) : max (f x) 0 = (f x + |f x|)/2 := by
    rcases le_total 0 (f x) with h | h
    · rw [max_eq_left h, abs_of_nonneg h]; ring
    · rw [max_eq_right h, abs_of_nonpos h]; ring
  simp_rw [hplus, ← Finset.expect_div, Finset.expect_add_distrib, hf]
  unfold H
  linarith

section Residual

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The weight of residual labels opposite to their prescribed sign.
The mismatch indicators are independent unbiased bits. -/
noncomputable def mismatchMass (w : ι → ℝ) (x : ι → Bool) : ℝ :=
  ∑ i, if x i then w i else 0

omit [DecidableEq ι] in
private theorem mismatch_as_signs (w : ι → ℝ) (x : ι → Bool) :
    mismatchMass w x = ((∑ i, w i) + (∑ i, w i * sign (x i))) / 2 := by
  have h (i : ι) : (if x i then w i else 0) = (w i + w i * sign (x i)) / 2 := by
    cases x i <;> simp [sign]
  simp_rw [mismatchMass, h, div_eq_mul_inv, ← Finset.sum_mul, Finset.sum_add_distrib]

private theorem mean_sign_sum (w : ι → ℝ) : (𝔼 x : ι → Bool, ∑ i, w i * sign (x i)) = 0 := by
  simp_rw [Finset.expect_sum_comm, ← Finset.mul_expect, mean_sign]
  simp

/-- The residual mismatch mass has mean r/2 and variance at most ur/4
when each residual label has weight in [0,u]. -/
theorem mean_residual_hinge (w : ι → ℝ) (u d : ℝ)
    (hw : ∀ i, 0 ≤ w i) (hu : ∀ i, w i ≤ u) :
    (𝔼 x : ι → Bool, max (mismatchMass w x - d) 0) ≤
      H ((∑ i, w i)/2 - d) (u*(∑ i, w i)/4) := by
  let r := ∑ i, w i
  let S (x : ι → Bool) := ∑ i, w i * sign (x i)
  have hmean : (𝔼 x, S x) = 0 := mean_sign_sum w
  have hvar : (𝔼 x, (S x)^2) = ∑ i, (w i)^2 := mean_sq_sign_sum w
  have hbound : (∑ i, (w i)^2) ≤ u * r := by
    dsimp only [r]
    rw [Finset.mul_sum]
    exact Finset.sum_le_sum fun i _ => by
      rw [sq]; exact mul_le_mul_of_nonneg_right (hu i) (hw i)
  have hshift (x : ι → Bool) : mismatchMass w x - d = r/2 - d + S x/2 := by
    rw [mismatch_as_signs]; dsimp only [r, S]; ring
  apply mean_positivePart_le
  · simp_rw [hshift, Finset.expect_add_distrib, ← Finset.expect_div, Fintype.expect_const, hmean]
    ring
  · have hsq (x : ι → Bool) : (mismatchMass w x - d)^2 =
        (r/2-d)^2 + (r/2-d)*S x + (S x)^2/4 := by rw [hshift]; ring
    simp_rw [hsq, Finset.expect_add_distrib, Fintype.expect_const,
      ← Finset.mul_expect, ← Finset.expect_div, hmean, hvar]
    change _ ≤ (r/2-d)^2 + u*r/4
    linarith

noncomputable def discount (r η u : ℝ) :=
  2*(r+η) - 4*H (r/2-1/16) (u*r/4) - 16*H (r/2-1/16+η) (u*r/4)

/-- Convert the two response-gain expectations on the agreement group
to the explicit real discount used in the interval calculation. -/
theorem agreement_discount (w : ι → ℝ) (u η U localMean : ℝ)
    (hw : ∀ i, 0 ≤ w i) (hu : ∀ i, w i ≤ u)
    (response : localMean ≤ 3 + U/2 - 2*((∑ i, w i)+η) +
      4*(𝔼 x, max (mismatchMass w x-1/16) 0) +
      16*(𝔼 x, max (mismatchMass w x-(1/16-η)) 0)) :
    localMean ≤ 3 + U/2 - discount (∑ i, w i) η u := by
  have h₁ := mean_residual_hinge w u (1/16) hw hu
  have h₂ := mean_residual_hinge w u (1/16-η) hw hu
  rw [show (∑ i, w i)/2-(1/16-η) = (∑ i, w i)/2-1/16+η by ring] at h₂
  unfold discount
  linarith

end Residual

/-- The two mixed patterns with the same winning head permit this
paired bound. The signed mismatch on the remaining quarter is in
[-t,t]. -/
theorem pair_response {a t v : ℝ} (hv₁ : -t ≤ v) (hv₂ : v ≤ t) :
    max (a-(t+v)/2) 0 + max (a-(t-v)/2) 0 ≤ max a 0 + max (a-t) 0 := by
  simp only [max_def]
  split_ifs <;> linarith

/-- Sum the three paired bounds over the eight sign patterns. -/
theorem three_quarter_response (t : Fin 3 → ℝ) (ht : ∀ i, 0 ≤ t i) (T : ℝ) (hT : T = ∑ i, t i) :
    (3 * max (T-1/4) 0 + ∑ i, max (T-t i-1/4) 0) / 8 ≤
      (5/8) * max (T-1/4) 0 := by
  rw [Fin.sum_univ_three] at hT ⊢
  simp only [max_def]
  split_ifs <;> linarith [ht 0, ht 1, ht 2]

end Levine.Triangle
