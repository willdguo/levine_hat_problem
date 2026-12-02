import Levine.FiveHatHiddenSigns
import Mathlib.Algebra.BigOperators.Field

/-! Pair the lighter input mass of one physical output hat with an equal
amount of its heavier input mass. The indices can retain the entire
visible word and the entire hidden stack. -/

namespace Levine.FiveHats.Paired

open Finset
open scoped BigOperators

variable {X Y : Type*} [Fintype X] [Fintype Y]

/-- Single heavy inputs and two-input moves exhaust both original masses. -/
structure Split (A : X → ℚ) (B : Y → ℚ) where
  single : X → ℚ
  joint : X → Y → ℚ
  single_nonneg : ∀ x, 0 ≤ single x
  joint_nonneg : ∀ x y, 0 ≤ joint x y
  heavy : ∀ x, single x + ∑ y, joint x y = A x
  light : ∀ y, ∑ x, joint x y = B y

theorem split_exists (A : X → ℚ) (B : Y → ℚ) (hA : ∀ x, 0 ≤ A x)
    (hB : ∀ y, 0 ≤ B y) (hh : (∑ y, B y) ≤ ∑ x, A x) : Nonempty (Split A B) := by
  let H := ∑ x, A x
  have hH : 0 ≤ H := sum_nonneg fun x _ => hA x
  by_cases hz : H = 0
  · refine ⟨⟨A, fun _ _ => 0, hA, fun _ _ => le_rfl, fun x => by simp, ?_⟩⟩
    intro y
    have hy := single_le_sum (f := B) (fun i _ => hB i) (mem_univ y)
    have : B y = 0 := le_antisymm (hy.trans (hh.trans hz.le)) (hB y)
    simp [this]
  · let C := fun x y => A x / H * B y
    have hC (x y) : 0 ≤ C x y := mul_nonneg (div_nonneg (hA x) hH) (hB y)
    have row (x) : (∑ y, C x y) ≤ A x := by
      unfold C
      rw [← Finset.mul_sum]
      calc
        _ ≤ A x / H * H := mul_le_mul_of_nonneg_left hh (div_nonneg (hA x) hH)
        _ = A x := div_mul_cancel₀ _ hz
    refine ⟨⟨fun x => A x - ∑ y, C x y, C, fun x => sub_nonneg.mpr (row x), hC,
      fun x => sub_add_cancel _ _, ?_⟩⟩
    intro y
    unfold C
    rw [← Finset.sum_mul, ← Finset.sum_div]
    change H / H * B y = B y
    simp [hz]

namespace Split

variable {A : X → ℚ} {B : Y → ℚ} (p : Split A B)

theorem single_le (x : X) : p.single x ≤ A x := by
  rw [← p.heavy x]
  exact le_add_of_nonneg_right (sum_nonneg fun y _ => p.joint_nonneg x y)

theorem joint_le_heavy (x : X) (y : Y) : p.joint x y ≤ A x := by
  rw [← p.heavy x]
  exact (single_le_sum (f := p.joint x) (fun j _ => p.joint_nonneg x j) (mem_univ y)).trans
    (le_add_of_nonneg_left (p.single_nonneg x))

theorem joint_le_light (x : X) (y : Y) : p.joint x y ≤ B y := by
  rw [← p.light y]
  exact single_le_sum (f := fun j => p.joint j y) (fun j _ => p.joint_nonneg j y) (mem_univ x)

/-- The identity holds for every test on each full input separately.
In particular the tests may contain the signs of any hidden hat. -/
theorem integrate (F : X → ℚ) (G : Y → ℚ) :
    (∑ x, F x * A x) + (∑ y, G y * B y) =
      (∑ x, F x * p.single x) + ∑ x, ∑ y, (F x + G y) * p.joint x y := by
  calc
    _ = (∑ x, F x * (p.single x + ∑ y, p.joint x y)) +
        ∑ y, G y * ∑ x, p.joint x y := by simp only [p.heavy, p.light]
    _ = _ := by
      simp only [mul_add, add_mul, Finset.mul_sum, Finset.sum_add_distrib]
      rw [Finset.sum_comm (s := (univ : Finset Y)) (t := (univ : Finset X))]
      ring

/-- A joint move pays the defect at its heavy input once, even though
both of its inputs enter the physical score. -/
theorem charge (c d : X → ℚ) (e : X → Y → ℚ)
    (hs : ∀ x, 0 < p.single x → d x ≤ c x)
    (hj : ∀ x y, 0 < p.joint x y → e x y ≤ c x) :
    (∑ x, d x * p.single x) + (∑ x, ∑ y, e x y * p.joint x y) ≤ ∑ x, c x * A x := by
  have h := p.integrate c (fun _ => 0)
  simp only [zero_mul, Finset.sum_const_zero, add_zero] at h
  rw [h]
  apply add_le_add
  · apply sum_le_sum
    intro x _
    obtain hz | hp := (p.single_nonneg x).eq_or_lt
    · simp [← hz]
    · exact mul_le_mul_of_nonneg_right (hs x hp) hp.le
  · apply sum_le_sum
    intro x _
    apply sum_le_sum
    intro y _
    obtain hz | hp := (p.joint_nonneg x y).eq_or_lt
    · simp [← hz]
    · exact mul_le_mul_of_nonneg_right (hj x y hp) hp.le

end Split

end Levine.FiveHats.Paired
