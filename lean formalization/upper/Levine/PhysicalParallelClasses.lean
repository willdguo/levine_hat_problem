import Levine.PhysicalStarSections

/-! The product of the two endpoint stars is the indicator of a
parallel class. Thus an identity satisfied by every product of two cuts
must hold on each parallel class separately. -/
namespace Levine.PhysicalParallelClasses

open Anchor CutSpace GraphReduction QuotientBridge RankSeven PhysicalStarSections Finset
open private same_ends star_at from Levine.PhysicalStarSections
open scoped Classical BigOperators

noncomputable def classWord (S : Submodule Bit (Point → Bit)) (v : Point) : Point → Bit :=
  fun w => if sameColumn S v w then 1 else 0

theorem endpoints {n : ℕ} (i j : Point → Fin n) (distinct : ∀ v, i v ≠ j v) (v : Point) :
    star i j (i v) * star i j (j v) = classWord (LinearMap.range (cutMap i j)) v := by
  funext w
  have together : sameColumn (LinearMap.range (cutMap i j)) v w ↔
      (i v = i w ∨ i v = j w) ∧ (j v = i w ∨ j v = j w) := by
    rw [same_ends i j distinct v w]
    have diff := distinct v
    aesop
  by_cases a : i v = i w ∨ i v = j w <;> by_cases b : j v = i w ∨ j v = j w <;>
    simp [Pi.mul_apply, star_at i j distinct, classWord, together, a, b]

/-- The span of pointwise products of physical cuts contains each
parallel-class indicator, including for graphs with repeated edges. -/
theorem mem_square {n : ℕ} (i j : Point → Fin n) (distinct : ∀ v, i v ≠ j v) (v : Point) :
    let S := LinearMap.range (cutMap i j)
    classWord S v ∈ Submodule.span Bit {g | ∃ a ∈ S, ∃ b ∈ S, g = a * b} := by
  apply Submodule.subset_span
  exact ⟨star i j (i v), LinearMap.mem_range_self _ _, star i j (j v),
    LinearMap.mem_range_self _ _, (endpoints i j distinct v).symm⟩

/-- A parity relation on all products of cuts gives a finite obstruction
whenever it has odd intersection with one parallel class. -/
theorem parity {n : ℕ} (i j : Point → Fin n) (distinct : ∀ v, i v ≠ j v)
    (D : Finset Point) (zero : ∀ a ∈ LinearMap.range (cutMap i j),
      ∀ b ∈ LinearMap.range (cutMap i j), (∑ w ∈ D, a w * b w) = 0) (v : Point) :
    (∑ w ∈ D, classWord (LinearMap.range (cutMap i j)) v w) = 0 := by
  rw [←endpoints i j distinct v]
  exact zero _ (LinearMap.mem_range_self _ _) _ (LinearMap.mem_range_self _ _)

end Levine.PhysicalParallelClasses
