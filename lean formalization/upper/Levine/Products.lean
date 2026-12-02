import Levine.Physical

/-! How a joint price for a pair of high graphs bounds the chart of
their product. Each sign assignment permits only pairs of four-bit
labels with equal restrictions to the old three generators. -/

namespace Levine.Product

open Finset FiniteGame Anchor
open scoped BigOperators Classical

abbrev Label := Four →ₗ[Bit] Bit

def Compatible (r s : Label) : Prop := ∀ u : Three, r (u,0) = s (u,0)

theorem actual_compatible {n : ℕ} (T : Three →ₗ[Bit] Observations n)
    (y z : Observations n) (j : Fin n) :
    Compatible (selectedLabel (extend T y) j) (selectedLabel (extend T z) j) := by
  intro u
  simp [selectedLabel, extend]

def productSign (r s : Label) (u : Three) : ℤ := hatCharacter (r (u,1) + s (0,1))

theorem actual_product_sign {n : ℕ} (T : Three →ₗ[Bit] Observations n)
    (y z : Observations n) (j : Fin n) (u : Three) :
    productSign (selectedLabel (extend T y) j) (selectedLabel (extend T z) j) u =
      hatCharacter (selectedLabel (extend T (y+z)) j (u,1)) := by
  simp [productSign, selectedLabel, extend, add_assoc]

noncomputable def mean (X : Type*) [Fintype X] : (X → ℝ) →ₗ[ℝ] ℝ :=
  (Fintype.card X : ℝ)⁻¹ • ∑ x : X, (LinearMap.proj x : (X → ℝ) →ₗ[ℝ] ℝ)

theorem mean_apply {X : Type*} [Fintype X] (f : X → ℝ) :
    mean X f = (Fintype.card X : ℝ)⁻¹ * ∑ x, f x := by
  simp [mean, smul_eq_mul]

theorem mean_mono {X : Type*} [Fintype X] {f g : X → ℝ} (h : ∀ x, f x ≤ g x) :
    mean X f ≤ mean X g := by
  rw [mean_apply, mean_apply]
  exact mul_le_mul_of_nonneg_left (sum_le_sum fun x _ => h x) (by positivity)

noncomputable def loss {X R : Type*} (p q : X → R → ℝ) (pMax qMax : X → ℝ)
    (x : X) (r s : R) : ℝ := (7/4) * ((pMax x - p x r) + (qMax x - q x s))

/-- A pointwise support estimate on each group of product slots can be
integrated against any two compatible choices. Prices are fixed before
the expectation is taken. -/
theorem deficit_of_joint_prices {X R I : Type*} [Fintype X] [Fintype I]
    (compat : R → R → Prop) (r s : X → R) (hr : ∀ x, compat (r x) (s x))
    (p q : X → R → ℝ) (pMax qMax : X → ℝ)
    (Z : I → X → R → R → ℝ) (price : I → ℝ) (cap : I → X → ℝ)
    (L By Bz Bproduct : ℝ) (hy : L < By) (hz : L < Bz)
    (hp : By ≤ mean X (fun x => p x (r x))) (hq : Bz ≤ mean X (fun x => q x (s x)))
    (hproduct : Bproduct = ∑ i, mean X (fun x => Z i x (r x) (s x)))
    (hsupport : ∀ i x a b, compat a b →
      Z i x a b - price i * loss p q pMax qMax x a b ≤ cap i x)
    (hweight : (1/2 : ℝ) ≤ ∑ i, price i)
    (hcap : (∑ i, (mean X (cap i) + price i * ((7/4) * (mean X pMax + mean X qMax - 2*L)))) ≤ L) :
    (7/8) * ((By-L) + (Bz-L)) ≤ L - Bproduct := by
  let D := fun x => loss p q pMax qMax x (r x) (s x)
  let t : ℝ := (7/4) * (mean X pMax + mean X qMax - 2*L)
  have hD : mean X D = (7/4) * ((mean X pMax - mean X (fun x => p x (r x))) +
      (mean X qMax - mean X (fun x => q x (s x)))) := by
    change mean X ((7/4 : ℝ) • ((pMax - (fun x => p x (r x))) +
      (qMax - (fun x => q x (s x))))) = _
    rw [map_smul, map_add, map_sub, map_sub, smul_eq_mul]
  have hgap : (7/4) * ((By-L)+(Bz-L)) ≤ t - mean X D := by dsimp [t]; linarith
  have hnonneg : 0 ≤ t - mean X D := by linarith
  have hpoint (i : I) :
      mean X (fun x => Z i x (r x) (s x)) - price i * mean X D ≤ mean X (cap i) := by
    have h := mean_mono (f := (fun x => Z i x (r x) (s x)) - price i • D)
      (g := cap i) (fun x => hsupport i x _ _ (hr x))
    simpa only [map_sub, map_smul, smul_eq_mul] using h
  have hs := sum_le_sum (s := (univ : Finset I)) fun i _ => hpoint i
  change (∑ i, (mean X (cap i) + price i * t)) ≤ L at hcap
  rw [sum_add_distrib, ← sum_mul] at hcap
  rw [sum_sub_distrib, ← sum_mul, ← hproduct] at hs
  have hm := mul_le_mul_of_nonneg_right hweight hnonneg
  linarith only [hs, hcap, hgap, hm]

end Levine.Product
