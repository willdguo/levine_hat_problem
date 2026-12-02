import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Data.Finset.Max
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Finite certificate inequalities for Levine's hat game

A sign assignment on the hats of a graph is denoted by `x`. A single four-bit
label `r` determines the contributions of all edges at that assignment.
After conditioning on the graph hats, any remaining hats may randomize the
choice of this label. The same conditional distribution occurs in every row.
-/

namespace Levine.Certificate

open scoped BigOperators

section Exterior

variable {K X R T : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
variable [Fintype X] [Fintype R] [Fintype T]

/-- The conditional distribution of the one chosen label, given the graph hats. -/
structure Decoder (X R K : Type*) [Fintype R] [AddCommMonoid K] [LE K] [One K] where
  mass : X → R → K
  nonneg : ∀ x r, 0 ≤ mass x r
  total : ∀ x, ∑ r, mass x r = 1

/-- Conditioning any deterministic selector on its unused random coordinates
produces a decoder of exactly this form. -/
noncomputable def Decoder.ofHidden {H : Type*} [Fintype H]
    (ν : H → K) (hν : ∀ h, 0 ≤ ν h) (hν₁ : ∑ h, ν h = 1)
    (select : X → H → R) : Decoder X R K := by
  classical
  exact
    { mass := fun x r ↦ ∑ h, if select x h = r then ν h else 0
      nonneg := fun x r ↦ Finset.sum_nonneg fun h _ ↦ by split <;> simp [hν]
      total := fun x ↦ by
        rw [Finset.sum_comm]
        simpa using hν₁ }

/-- Integrate a score jointly over the observed signs and their decoded label. -/
def expectation (μ : X → K) (p : Decoder X R K) (score : X → R → K) : K :=
  ∑ x, μ x * ∑ r, p.mass x r * score x r

theorem expectation_mono (μ : X → K) (hμ : ∀ x, 0 ≤ μ x) (p : Decoder X R K)
    {f g : X → R → K} (h : ∀ x r, f x r ≤ g x r) :
    expectation μ p f ≤ expectation μ p g := by
  apply Finset.sum_le_sum
  intro x _
  apply mul_le_mul_of_nonneg_left _ (hμ x)
  exact Finset.sum_le_sum fun r _ ↦ mul_le_mul_of_nonneg_left (h x r) (p.nonneg x r)

omit [IsStrictOrderedRing K] in
theorem expectation_add (μ : X → K) (p : Decoder X R K) (f g : X → R → K) :
    expectation μ p (fun x r ↦ f x r + g x r) =
      expectation μ p f + expectation μ p g := by
  simp only [expectation, mul_add, Finset.sum_add_distrib]

omit [IsStrictOrderedRing K] in
theorem expectation_left (μ : X → K) (p : Decoder X R K) (f : X → K) :
    expectation μ p (fun x _ ↦ f x) = ∑ x, μ x * f x := by
  simp only [expectation, ← Finset.sum_mul, p.total, one_mul]

theorem expectation_ofHidden {H : Type*} [Fintype H]
    (μ : X → K) (ν : H → K) (hν : ∀ h, 0 ≤ ν h) (hν₁ : ∑ h, ν h = 1)
    (select : X → H → R) (f : X → R → K) :
    expectation μ (.ofHidden ν hν hν₁ select) f =
      ∑ x, μ x * ∑ h, ν h * f x (select x h) := by
  classical
  unfold expectation Decoder.ofHidden
  apply Finset.sum_congr rfl
  intro x _
  congr 1
  simp_rw [Finset.sum_mul]
  rw [Finset.sum_comm]
  simp

omit [IsStrictOrderedRing K] in
theorem expectation_scale (μ : X → K) (p : Decoder X R K) (c : K) (f : X → R → K) :
    expectation μ p (fun x r ↦ c * f x r) = c * expectation μ p f := by
  unfold expectation
  simp_rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro x _
  apply Finset.sum_congr rfl
  intro r _
  ring

omit [IsStrictOrderedRing K] in
theorem expectation_sum (μ : X → K) (p : Decoder X R K) (f : T → X → R → K) :
    expectation μ p (fun x r ↦ ∑ t, f t x r) = ∑ t, expectation μ p (f t) := by
  unfold expectation
  simp only [Finset.mul_sum]
  rw [Finset.sum_comm (s := (Finset.univ : Finset T)) (t := (Finset.univ : Finset X))]
  apply Finset.sum_congr rfl
  intro x _
  exact Finset.sum_comm

/-- A nonnegative mixture of exterior bounds followed by a pointwise support
bound gives a bound valid for every decoder. An extra penalty may depend on
both the assignment and the label, as in the seven-hat/triangle comparison. -/
theorem weighted_exterior_le (μ : X → K) (hμ : ∀ x, 0 ≤ μ x) (p : Decoder X R K)
    (n : T → K) (hn : ∀ t, 0 ≤ n t) (row : T → X → R → K)
    (B : K) (hB : ∀ t, B ≤ expectation μ p (row t))
    (cap : X → K) (penalty : X → R → K)
    (hsupport : ∀ x r, (∑ t, n t * row t x r) ≤ cap x + penalty x r) :
    (∑ t, n t) * B ≤ (∑ x, μ x * cap x) + expectation μ p penalty := by
  calc
    (∑ t, n t) * B = ∑ t, n t * B := Finset.sum_mul ..
    _ ≤ ∑ t, n t * expectation μ p (row t) :=
      Finset.sum_le_sum fun t _ ↦ mul_le_mul_of_nonneg_left (hB t) (hn t)
    _ = expectation μ p (fun x r ↦ ∑ t, n t * row t x r) := by
      rw [expectation_sum μ p (fun t x r ↦ n t * row t x r)]
      exact Finset.sum_congr rfl fun t _ ↦ (expectation_scale μ p (n t) (row t)).symm
    _ ≤ expectation μ p (fun x r ↦ cap x + penalty x r) :=
      expectation_mono μ hμ p hsupport
    _ = _ := by rw [expectation_add μ p (fun x _ ↦ cap x) penalty, expectation_left]

end Exterior

/-- Interchange the sums over exterior normals and edge positions. The
coefficient of an edge is the sum of the weights of its incident exteriors. -/
theorem sum_exterior_weights {K T V : Type*} [Semiring K] [Fintype T] [Fintype V]
    (n : T → K) (inside : T → V → Bool) (edge : V → K) :
    (∑ t, n t * ∑ v, if inside t v then edge v else 0) =
      ∑ v, (∑ t, if inside t v then n t else 0) * edge v := by
  simp only [Finset.mul_sum, Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro v _
  apply Finset.sum_congr rfl
  intro t _
  split <;> simp_all

section Product

variable {G K : Type*} [Fintype G] [Nonempty G]
variable [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Integrate the product deficit. Translating by one maximizer of `B`
pays for all positive excesses, since a translation permutes the words. -/
theorem sum_le_of_product_deficit (B : G → K) (L : K) (shift : G → Equiv.Perm G)
    (hpair : ∀ y z, L < B y → L < B z →
      (7 / 8 : K) * ((B y - L) + (B z - L)) ≤ L - B (shift y z)) :
    (∑ y, B y) ≤ (Fintype.card G : K) * L := by
  classical
  obtain ⟨m, _, hm⟩ := Finset.exists_max_image (Finset.univ : Finset G) B Finset.univ_nonempty
  let d := fun x ↦ max 0 (L - B x)
  have hp (x : G) : B x ≤ L + d (shift m x) - d x := by
    have hdm : 0 ≤ d (shift m x) := le_max_left _ _
    by_cases h : L < B x
    · have hm' := hm x (Finset.mem_univ x)
      have hpx := hpair m x (lt_of_lt_of_le h hm') h
      have hd : d x = 0 := max_eq_left (sub_nonpos.mpr h.le)
      have hdm' : L - B (shift m x) ≤ d (shift m x) := le_max_right _ _
      rw [hd]
      linarith
    · have hd : d x = L - B x := max_eq_right (sub_nonneg.mpr (le_of_not_gt h))
      rw [hd]
      linarith
  calc
    (∑ y, B y) ≤ ∑ y, (L + d (shift m y) - d y) := Finset.sum_le_sum fun y _ ↦ hp y
    _ = (Fintype.card G : K) * L := by
      rw [Finset.sum_sub_distrib, Finset.sum_add_distrib, Equiv.sum_comp (shift m) d]
      simp

end Product

end Levine.Certificate
