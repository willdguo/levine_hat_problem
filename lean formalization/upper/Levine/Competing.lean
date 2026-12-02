import Levine.Physical

/-! The alternative maximizing-anchor inequalities used in the nine
pointwise exclusions. The map from existing labels to new labels can
be arbitrary. The resulting assignment is linear in the formal slot. -/

namespace Levine

open Finset Anchor FiniteGame
open scoped BigOperators Classical

noncomputable def arrowScore {n : ℕ} (g : Strategy n) (y : Observations n)
    (i j : Fin n) : ℝ :=
  ((score g (physicalWord n y) i - score g (physicalWord n y) j : ℤ) : ℝ) /
    (2 * (wordCount n : ℝ))

theorem arrowScore_le_halfRange {n : ℕ} (hn : 0 < n) (g : Strategy n)
    (y : Observations n) (i j : Fin n) : arrowScore g y i j ≤ halfRange hn g y := by
  apply div_le_div_of_nonneg_right _ (by positivity)
  exact_mod_cast sub_le_sub (score_le_maxScore hn g (physicalWord n y) i)
    (minScore_le_score hn g (physicalWord n y) j)

def competingAnchor {n : ℕ} (S : Four →ₗ[Bit] Observations n)
    (k : (Four →ₗ[Bit] Bit) → Three →ₗ[Bit] Bit) : Three →ₗ[Bit] Observations n :=
  LinearMap.pi fun j => k (selectedLabel S j)

@[simp] theorem competingAnchor_apply {n : ℕ} (S : Four →ₗ[Bit] Observations n)
    (k : (Four →ₗ[Bit] Bit) → Three →ₗ[Bit] Bit) (u : Three) (j : Fin n) :
    competingAnchor S k u j = k (selectedLabel S j) u := rfl

theorem competing_price {n : ℕ} (hn : 0 < n) (g : Strategy n)
    (T : Three →ₗ[Bit] Observations n) (hT : Maximizes (halfRange hn g) T)
    (y : Observations n) (k : (Four →ₗ[Bit] Bit) → Three →ₗ[Bit] Bit)
    (head tail : Three → Fin n) :
    exterior (halfRange hn g) T y ≤
      (∑ v : Four, halfRange hn g (extend T y v)) -
        ∑ u : Three, arrowScore g (competingAnchor (extend T y) k u) (head u) (tail u) := by
  let R := halfRange hn g
  let T' := competingAnchor (extend T y) k
  have h : (∑ u : Three, arrowScore g (T' u) (head u) (tail u)) ≤ interior R T' :=
    Finset.sum_le_sum fun u _ => arrowScore_le_halfRange hn g _ _ _
  rw [split_chart]
  linarith [h.trans (hT T')]

abbrev Two := Fin 2 → Bit

private def extendPlane {A : Type*} [AddCommGroup A] [Module Bit A]
    (P : Two →ₗ[Bit] A) (z : A) : (Two × Bit) →ₗ[Bit] A where
  toFun v := P v.1 + v.2 • z
  map_add' v w := by simp [add_smul, add_add_add_comm]
  map_smul' s v := by simp [smul_add, mul_smul]

/-- Holding two generators fixed and choosing the third uniformly gives
four translates of the global mean, with multiplicities allowed. -/
theorem random_completion {A : Type*} [AddCommGroup A] [Module Bit A] [Fintype A]
    (R : A → ℝ) {T : Three →ₗ[Bit] A} (hT : Maximizes R T) (P : Two →ₗ[Bit] A) :
    (Fintype.card A : ℝ) * (∑ v : Two, R (P v)) + 4 * ∑ z : A, R z ≤
      (Fintype.card A : ℝ) * interior R T := by
  let e : Three ≃ₗ[Bit] Two × Bit := LinearEquiv.ofFinrankEq _ _ (by
    simp [Three, Two, Module.finrank_prod])
  have hb : (univ : Finset Bit) = {0, 1} := by decide
  have localBound (z : A) :
      (∑ v : Two, R (P v)) + (∑ v : Two, R (P v + z)) ≤ interior R T := by
    have hm := hT ((extendPlane P z).comp e.toLinearMap)
    change (∑ u : Three, R (extendPlane P z (e u))) ≤ _ at hm
    have he : (∑ u : Three, R (extendPlane P z (e u))) =
        ∑ v : Two × Bit, R (extendPlane P z v) := by
      simpa only [LinearEquiv.coe_toEquiv] using
        Equiv.sum_comp e.toEquiv (fun v : Two × Bit => R (extendPlane P z v))
    rw [he, Fintype.sum_prod_type] at hm
    simpa [hb, extendPlane, Finset.sum_add_distrib] using hm
  have hm := Finset.sum_le_sum (s := (univ : Finset A)) fun z _ => localBound z
  have shift (v : Two) : (∑ z : A, R (P v + z)) = ∑ z : A, R z :=
    Equiv.sum_comp (Equiv.addLeft (P v)) R
  have hc : Fintype.card Two = 4 := by decide
  have hex : (∑ z : A, ∑ v : Two, R (P v + z)) = 4 * ∑ z : A, R z := by
    rw [Finset.sum_comm]
    simp_rw [shift]
    simp [hc]
  rw [Finset.sum_add_distrib, hex] at hm
  simpa only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul] using hm

theorem random_completion_credit {n : ℕ} (hn : 0 < n) (g : Strategy n)
    {T : Three →ₗ[Bit] Observations n} (hT : Maximizes (halfRange hn g) T)
    (P : Two →ₗ[Bit] Observations n) (hh : 2/5 < bestValue hn g)
    (head tail : Two → Fin n) :
    (∑ v : Two, arrowScore g (P v) (head v) (tail v)) + 8/5 ≤ interior (halfRange hn g) T := by
  have hm := random_completion (halfRange hn g) hT P
  rw [observation_count, sum_halfRange] at hm
  have him : (wordCount n : ℝ) * ((∑ v : Two, halfRange hn g (P v)) + 4 * bestValue hn g) ≤
      (wordCount n : ℝ) * interior (halfRange hn g) T := by linarith
  have hm' := le_of_mul_le_mul_left him (wordCount_pos n)
  have har : (∑ v : Two, arrowScore g (P v) (head v) (tail v)) ≤
      ∑ v : Two, halfRange hn g (P v) :=
    Finset.sum_le_sum fun _ _ => arrowScore_le_halfRange hn g _ _ _
  linarith

end Levine
