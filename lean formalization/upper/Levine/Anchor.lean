import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Field.ZMod
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Real.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.Tactic.Linarith

/-! The maximizing anchor from the upper-bound argument. Coordinates in the
formal four-dimensional space are kept even when they represent identical
observations. In particular the extension map below need not be injective. -/

namespace Levine.Anchor

open Finset
open scoped BigOperators Classical

abbrev Bit := ZMod 2
abbrev Three := Fin 3 → Bit
abbrev Four := Three × Bit

variable {A : Type*} [AddCommGroup A] [Module Bit A]

/-- Including the zero slot adds the same term to every candidate anchor. -/
def interior (R : A → ℝ) (T : Three →ₗ[Bit] A) : ℝ :=
  ∑ u : Three, R (T u)

def Maximizes (R : A → ℝ) (T : Three →ₗ[Bit] A) : Prop :=
  ∀ T' : Three →ₗ[Bit] A, interior R T' ≤ interior R T

theorem exists_maximizer [Finite A] (R : A → ℝ) :
    ∃ T : Three →ₗ[Bit] A, Maximizes R T := by
  classical
  letI : Finite (Three →ₗ[Bit] A) :=
    Finite.of_injective (fun f : Three →ₗ[Bit] A => (f : Three → A)) DFunLike.coe_injective
  letI := Fintype.ofFinite (Three →ₗ[Bit] A)
  obtain ⟨T, _, hm⟩ := Finset.exists_max_image (Finset.univ : Finset (Three →ₗ[Bit] A))
    (interior R) Finset.univ_nonempty
  exact ⟨T, fun T' => hm T' (mem_univ _)⟩

def extend (T : Three →ₗ[Bit] A) (y : A) : Four →ₗ[Bit] A where
  toFun v := T v.1 + v.2 • y
  map_add' v w := by simp [add_smul, add_add_add_comm]
  map_smul' s v := by simp [smul_add, mul_smul]

def exterior (R : A → ℝ) (T : Three →ₗ[Bit] A) (y : A) : ℝ :=
  ∑ u : Three, R (T u + y)

/-- Sum on the nonzero side of a formal linear equation. -/
noncomputable def cut (R : A → ℝ) (S : Four →ₗ[Bit] A) (φ : Four →ₗ[Bit] Bit) : ℝ :=
  ∑ v : {v : Four // φ v ≠ 0}, R (S v.1)

theorem split_chart (R : A → ℝ) (T : Three →ₗ[Bit] A) (y : A) :
    (∑ v : Four, R (extend T y v)) = interior R T + exterior R T y := by
  have hbits : (univ : Finset Bit) = {0, 1} := by decide
  rw [Fintype.sum_prod_type]
  simp [hbits, interior, exterior, extend, Finset.sum_add_distrib]

private theorem split_cut (R : A → ℝ) (S : Four →ₗ[Bit] A) (φ : Four →ₗ[Bit] Bit) :
    (∑ z : (LinearMap.ker φ), R (S z.1)) + cut R S φ = ∑ v : Four, R (S v) := by
  classical
  let p := fun v : Four => v ∈ LinearMap.ker φ
  have h := Fintype.sum_subtype_add_sum_subtype p (fun v => R (S v))
  convert h using 1
  congr 3
  unfold cut
  apply Finset.sum_congr _ (fun _ _ => rfl)
  ext z
  simp

/-- For a maximizing anchor the translated row is at most every one of the
fifteen exterior sums. Choosing the last-coordinate normal gives equality. -/
theorem exterior_le_cut (R : A → ℝ) {T : Three →ₗ[Bit] A} (hT : Maximizes R T)
    (y : A) (φ : Four →ₗ[Bit] Bit) (hφ : φ ≠ 0) :
    exterior R T y ≤ cut R (extend T y) φ := by
  classical
  have h3 : Module.finrank Bit Three = 3 := by simp [Three]
  have h4 : Module.finrank Bit Four = 4 := by simp [Four, Module.finrank_prod, h3]
  have hk := Module.Dual.finrank_ker_add_one_of_ne_zero (K := Bit) (V₁ := Four) (f := φ) hφ
  let e : Three ≃ₗ[Bit] (LinearMap.ker φ) :=
    LinearEquiv.ofFinrankEq Three (LinearMap.ker φ) (R := Bit) (by omega)
  let T' := (extend T y).comp ((LinearMap.ker φ).subtype.comp e.toLinearMap)
  have hi : (∑ z : (LinearMap.ker φ), R (extend T y z.1)) ≤ interior R T := by
    calc
      _ = interior R T' := (e.toEquiv.sum_comp (fun z : (LinearMap.ker φ) => R (extend T y z.1))).symm
      _ ≤ _ := hT T'
  linarith [split_chart R T y, split_cut R (extend T y) φ]

theorem cut_last (R : A → ℝ) (T : Three →ₗ[Bit] A) (y : A) :
    cut R (extend T y) (LinearMap.snd Bit Three Bit) = exterior R T y := by
  classical
  let φ := LinearMap.snd Bit Three Bit
  let e : Three ≃ (LinearMap.ker φ) :=
    { toFun := fun u => ⟨(u, 0), rfl⟩
      invFun := fun z => z.1.1
      left_inv := fun _ => rfl
      right_inv := fun ⟨⟨v, b⟩, hb⟩ => by
        change b = 0 at hb
        subst b
        rfl }
  have hi : (∑ z : (LinearMap.ker φ), R (extend T y z.1)) = interior R T := by
    rw [← e.sum_comp (fun z : (LinearMap.ker φ) => R (extend T y z.1))]
    simp [interior, extend, e]
  change cut R (extend T y) φ = exterior R T y
  linarith [split_chart R T y, split_cut R (extend T y) φ]

/-- Summing over the fourth generator counts every observation eight times. -/
theorem sum_exterior [Fintype A] (R : A → ℝ) (T : Three →ₗ[Bit] A) :
    ∑ y : A, exterior R T y = 8 * ∑ y : A, R y := by
  unfold exterior
  rw [Finset.sum_comm]
  have shift (u : Three) : (∑ y : A, R (T u + y)) = ∑ y : A, R y :=
    Equiv.sum_comp (Equiv.addLeft (T u)) R
  simp_rw [shift]
  have hcard : Fintype.card Three = 8 := by decide
  simp [hcard]

end Levine.Anchor
