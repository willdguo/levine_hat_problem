import Levine.Finite
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.DeriveFintype

/-! The five-hat certificates bound a sum of maxima of affine functions of
move masses. Each seed supplies linear inequalities on these masses. A
nonnegative weighted sum of the inequalities cuts out a simplex whose
axis intercepts and origin suffice to verify the desired upper bound.
-/

namespace Levine.FiveHats

open scoped BigOperators
open Finset

section Budgets

variable {I J : Type*} [Fintype I] [Fintype J]

theorem weighted_budget (M : I → J → ℚ) (b weights : I → ℚ) (p : J → ℚ)
    (hweights : ∀ i, 0 ≤ weights i) (hrows : ∀ i, ∑ j, M i j * p j ≤ b i) :
    ∑ j, (∑ i, weights i * M i j) * p j ≤ ∑ i, weights i * b i := by
  calc
    _ = ∑ i, weights i * ∑ j, M i j * p j := by
      simp_rw [Finset.sum_mul, Finset.mul_sum, mul_assoc]
      exact Finset.sum_comm
    _ ≤ _ := Finset.sum_le_sum fun i _ => mul_le_mul_of_nonneg_left (hrows i) (hweights i)

theorem exclude_of_negative_budget (M : I → J → ℚ) (b weights : I → ℚ) (p : J → ℚ)
    (hweights : ∀ i, 0 ≤ weights i) (hp : ∀ j, 0 ≤ p j)
    (hrows : ∀ i, ∑ j, M i j * p j ≤ b i)
    (hc : ∀ j, 0 ≤ ∑ i, weights i * M i j) (hnegative : ∑ i, weights i * b i < 0) : False := by
  have h := (Finset.sum_nonneg (s := univ)
    (fun j _ => mul_nonneg (hc j) (hp j))).trans (weighted_budget M b weights p hweights hrows)
  exact (not_lt_of_ge h) hnegative

theorem affine_le_of_intercepts (c d p : J → ℚ) (Q a L : ℚ)
    (hQ : 0 < Q) (hc : ∀ j, 0 < c j) (hp : ∀ j, 0 ≤ p j)
    (hbudget : ∑ j, c j * p j ≤ Q) (ha : a ≤ L)
    (haxis : ∀ j, a + d j * (Q / c j) ≤ L) :
    a + ∑ j, d j * p j ≤ L := by
  have hslope (j : J) : d j ≤ (L - a) / Q * c j := by
    have h : d j * (Q / c j) ≤ L - a := by linarith [haxis j]
    calc
      d j = d j * (Q / c j) * c j / Q := by field_simp [(hc j).ne', hQ.ne']
      _ ≤ (L - a) * c j / Q :=
        div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right h (hc j).le) hQ.le
      _ = _ := by ring
  have hscale : 0 ≤ (L - a) / Q := div_nonneg (sub_nonneg.mpr ha) hQ.le
  calc
    _ ≤ a + ∑ j, ((L - a) / Q * c j) * p j := by
      exact add_le_add_left (Finset.sum_le_sum fun j _ =>
        mul_le_mul_of_nonneg_right (hslope j) (hp j)) _
    _ = a + (L - a) / Q * ∑ j, c j * p j := by
      simp only [Finset.mul_sum, mul_assoc]
    _ ≤ a + (L - a) / Q * Q := add_le_add_left
      (mul_le_mul_of_nonneg_left hbudget hscale) _
    _ = L := by
      field_simp [hQ.ne']
      ring

end Budgets

variable {Z K J : Type*} [Fintype Z] [Fintype K] [Nonempty K] [Fintype J]

def contrast (a : Z → K → ℚ) (d : Z → K → J → ℚ) (p : J → ℚ) (z : Z) (k : K) : ℚ :=
  a z k + ∑ j, d z k j * p j

def sumMax (a : Z → K → ℚ) (d : Z → K → J → ℚ) (p : J → ℚ) : ℚ :=
  ∑ z, univ.sup' univ_nonempty (contrast a d p z)

def singleMove [DecidableEq J] (j : J) (mass : ℚ) : J → ℚ :=
  fun k => if k = j then mass else 0

omit [Fintype K] [Nonempty K] in
private theorem sum_selected_eq (a : Z → K → ℚ) (d : Z → K → J → ℚ)
    (p : J → ℚ) (s : Z → K) :
    ∑ z, contrast a d p z (s z) =
      (∑ z, a z (s z)) + ∑ j, (∑ z, d z (s z) j) * p j := by
  unfold contrast
  rw [Finset.sum_add_distrib]
  simp_rw [Finset.sum_mul]
  exact congrArg (fun v => (∑ z, a z (s z)) + v) Finset.sum_comm

private theorem sum_selected_le (a : Z → K → ℚ) (d : Z → K → J → ℚ)
    (p : J → ℚ) (s : Z → K) :
    (∑ z, a z (s z)) + ∑ j, (∑ z, d z (s z) j) * p j ≤ sumMax a d p := by
  rw [← sum_selected_eq]
  exact Finset.sum_le_sum fun z _ => Finset.le_sup' _ (mem_univ (s z))

/-- The maximizing contrast can vary with the sign pattern. Each choice
of one contrast at each pattern still gives one affine function. -/
theorem sumMax_le_of_intercepts [DecidableEq J] (a : Z → K → ℚ)
    (d : Z → K → J → ℚ) (c p : J → ℚ) (Q L : ℚ)
    (hQ : 0 < Q) (hc : ∀ j, 0 < c j) (hp : ∀ j, 0 ≤ p j)
    (hbudget : ∑ j, c j * p j ≤ Q)
    (hzero : sumMax a d (fun _ => 0) ≤ L)
    (haxis : ∀ j, sumMax a d (singleMove j (Q / c j)) ≤ L) :
    sumMax a d p ≤ L := by
  classical
  have attained (z : Z) : ∃ k : K,
      univ.sup' univ_nonempty (contrast a d p z) = contrast a d p z k := by
    simpa using (Finset.exists_mem_eq_sup' (univ_nonempty : (univ : Finset K).Nonempty)
      (contrast a d p z))
  choose s hs using attained
  unfold sumMax
  simp_rw [hs]
  rw [sum_selected_eq]
  apply affine_le_of_intercepts c _ p Q _ L hQ hc hp hbudget
  · simpa using (sum_selected_le a d (fun _ => 0) s).trans hzero
  · intro j
    simpa [singleMove, mul_ite] using
      (sum_selected_le a d (singleMove j (Q / c j)) s).trans (haxis j)

section Certified

variable {I : Type*} [Fintype I] [DecidableEq J]

/-- The coefficients of one nonnegative row combination determine exactly
which axis intercepts have to be checked. -/
theorem sumMax_le_of_certificate (a : Z → K → ℚ) (d : Z → K → J → ℚ)
    (M : I → J → ℚ) (b weights : I → ℚ) (p : J → ℚ) (L : ℚ)
    (hweights : ∀ i, 0 ≤ weights i) (hp : ∀ j, 0 ≤ p j)
    (hrows : ∀ i, ∑ j, M i j * p j ≤ b i)
    (hbudget : 0 < ∑ i, weights i * b i) (hcost : ∀ j, 0 < ∑ i, weights i * M i j)
    (hzero : sumMax a d (fun _ => 0) ≤ L)
    (haxis : ∀ j, sumMax a d
      (singleMove j ((∑ i, weights i * b i) / (∑ i, weights i * M i j))) ≤ L) :
    sumMax a d p ≤ L :=
  sumMax_le_of_intercepts a d _ p _ L hbudget hcost hp
    (weighted_budget M b weights p hweights hrows) hzero haxis

end Certified

abbrev Head := Fin 5
abbrev FlipPattern := Fin 32

inductive ContrastKind where
  | heads (i j : Head)
  | headOutside (i : Head) (positive : Bool)
  | outsiders
  deriving DecidableEq, Fintype, Inhabited

/-- The bound on the actual difference of two scores at a fixed choice
of the five group flips. The term 1/16 is the monochromatic contribution
when one of the hats is outside the five. -/
def contrastValue (h : Head → ℚ) (e : ℚ) : ContrastKind → ℚ
  | .heads i j => h i - h j
  | .headOutside i true => h i + e + 1 / 16
  | .headOutside i false => -h i + e + 1 / 16
  | .outsiders => 2 * e + 1 / 16

theorem physical_contrast_le {H : Type*} (loc : H → Option Head)
    (mixed mono : H → ℚ) (h : Head → ℚ) (e : ℚ)
    (hon : ∀ u i, loc u = some i → mixed u = h i)
    (hoff : ∀ u, loc u = none → |mixed u| ≤ e)
    (hmonoHead : ∀ u v i j, loc u = some i → loc v = some j → mono u = mono v)
    (hmonoOutside : ∀ u v, loc u = none ∨ loc v = none → mono u - mono v ≤ 1 / 16)
    (u v : H) :
    mixed u + mono u - (mixed v + mono v) ≤
      univ.sup' univ_nonempty (contrastValue h e) := by
  cases hu : loc u with
  | none =>
    have hu' := abs_le.mp (hoff u hu)
    have hm := hmonoOutside u v (Or.inl hu)
    cases hv : loc v with
    | none =>
      apply le_trans _ (Finset.le_sup' (contrastValue h e) (mem_univ .outsiders))
      have hv' := abs_le.mp (hoff v hv)
      change _ ≤ 2 * e + 1 / 16
      linarith
    | some j =>
      apply le_trans _ (Finset.le_sup' (contrastValue h e) (mem_univ (.headOutside j false)))
      rw [hon v j hv]
      change _ ≤ -h j + e + 1 / 16
      linarith
  | some i =>
    cases hv : loc v with
    | none =>
      apply le_trans _ (Finset.le_sup' (contrastValue h e) (mem_univ (.headOutside i true)))
      have hv' := abs_le.mp (hoff v hv)
      have hm := hmonoOutside u v (Or.inr hv)
      rw [hon u i hu]
      change _ ≤ h i + e + 1 / 16
      linarith
    | some j =>
      apply le_trans _ (Finset.le_sup' (contrastValue h e) (mem_univ (.heads i j)))
      rw [hon u i hu, hon v j hv, hmonoHead u v i j hu hv]
      change _ ≤ h i - h j
      linarith

structure Moves (J : Type*) where
  reference : FlipPattern → Head → ℚ
  change : FlipPattern → Head → J → ℚ
  outside : FlipPattern → J → ℚ

def Moves.base (data : Moves J) (z : FlipPattern) : ContrastKind → ℚ :=
  contrastValue (data.reference z) 0

def Moves.slope (data : Moves J) (z : FlipPattern) : ContrastKind → J → ℚ
  | .heads i k, j => data.change z i j - data.change z k j
  | .headOutside i true, j => data.change z i j + data.outside z j
  | .headOutside i false, j => -data.change z i j + data.outside z j
  | .outsiders, j => 2 * data.outside z j

theorem Moves.contrast_eq (data : Moves J) (p : J → ℚ) (z : FlipPattern) (k : ContrastKind) :
    contrast data.base data.slope p z k = contrastValue
      (fun i => data.reference z i + ∑ j, data.change z i j * p j)
      (∑ j, data.outside z j * p j) k := by
  cases k with
  | heads i k =>
    simp [contrast, Moves.base, Moves.slope, contrastValue, sub_mul, Finset.sum_sub_distrib]
    ring
  | headOutside i b =>
    cases b <;>
      simp [contrast, Moves.base, Moves.slope, contrastValue, add_mul,
        Finset.sum_add_distrib, Finset.sum_neg_distrib] <;> ring
  | outsiders =>
    simp [contrast, Moves.base, Moves.slope, contrastValue, Finset.mul_sum, mul_assoc]
    ring

/-- Half the mean of the largest of the head and outside contrasts over
the 32 sign patterns. -/
def Moves.meanHalfRange (data : Moves J) (p : J → ℚ) : ℚ :=
  sumMax data.base data.slope p / 64

def referenceMean (h : FlipPattern → Head → ℚ) : ℚ :=
  (∑ z, univ.sup' univ_nonempty (contrastValue (h z) 0)) / 64

theorem Moves.meanHalfRange_zero (data : Moves J) :
    data.meanHalfRange (fun _ => 0) = referenceMean data.reference := by
  simp [Moves.meanHalfRange, sumMax, contrast, Moves.base, referenceMean]

theorem fiveHat_bound_of_certificate {I : Type*} [Fintype I] [DecidableEq J]
    (data : Moves J) (M : I → J → ℚ) (b weights : I → ℚ) (p : J → ℚ)
    (hweights : ∀ i, 0 ≤ weights i) (hp : ∀ j, 0 ≤ p j)
    (hrows : ∀ i, ∑ j, M i j * p j ≤ b i)
    (hbudget : 0 < ∑ i, weights i * b i) (hcost : ∀ j, 0 < ∑ i, weights i * M i j)
    (hzero : data.meanHalfRange (fun _ => 0) ≤ 2 / 5)
    (haxis : ∀ j, data.meanHalfRange
      (singleMove j ((∑ i, weights i * b i) / (∑ i, weights i * M i j))) ≤ 2 / 5) :
    data.meanHalfRange p ≤ 2 / 5 := by
  have h64 : (0 : ℚ) < 64 := by norm_num
  apply (div_le_iff₀ h64).mpr
  apply sumMax_le_of_certificate data.base data.slope M b weights p _
    hweights hp hrows hbudget hcost
  · exact (div_le_iff₀ h64).mp hzero
  · intro j
    exact (div_le_iff₀ h64).mp (haxis j)

end Levine.FiveHats
