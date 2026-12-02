import Levine.Products
import Levine.CutSpace

/-! Applying a joint price on product slots to the true physical
selectors. Index coincidences between any of the three charts are allowed. -/

namespace Levine.Product

open Finset FiniteGame Anchor CutSpace
open scoped BigOperators Classical

def outerPoint (u : Three) : Point := ⟨(u,1), by simp⟩

noncomputable def slotScore {n : ℕ} (hn : 0 < n) (g : Strategy n)
    (T : Three →ₗ[Bit] Observations n) (y z : Observations n)
    (u : Three) (x : Word n) (a b : Label) : ℝ :=
  let S := extend T (y+z)
  ((indicator (x (head hn g S (outerPoint u))) - indicator (x (tail hn g S (outerPoint u)))) *
    productSign a b u : ℤ)

theorem actual_product_exterior {n : ℕ} (hn : 0 < n) (g : Strategy n)
    (T : Three →ₗ[Bit] Observations n) (y z : Observations n) :
    Anchor.exterior (halfRange hn g) T (y+z) = ∑ u, mean (Word n) (fun x =>
      slotScore hn g T y z u x (selectedLabel (extend T y) (g x)) (selectedLabel (extend T z) (g x))) := by
  apply sum_congr rfl
  intro u _
  let S := extend T (y+z)
  have hs : S (outerPoint u).1 = T u + (y+z) := by simp [S, outerPoint, extend]
  rw [← hs, range_eq_value hn g S (outerPoint u), mean_apply, div_eq_inv_mul]
  congr 1
  push_cast
  apply sum_congr rfl
  intro x _
  simp only [slotScore, actual_product_sign, value, S, outerPoint, Int.cast_mul, Int.cast_sub]

section Grouping

variable {X I J : Type*} [Fintype X] [Fintype I] [Fintype J] [DecidableEq I]

theorem group_means (part : J → I) (Z : J → X → ℝ) :
    (∑ i, mean X (fun x => ∑ j, if part j = i then Z j x else 0)) =
      ∑ j, mean X (Z j) := by
  have hp (x : X) :
      (∑ i, ∑ j, if part j = i then Z j x else 0) = ∑ j, Z j x := by
    rw [sum_comm]
    simp
  simp only [mean_apply, ← Finset.mul_sum]
  congr 1
  rw [Finset.sum_comm (s := (univ : Finset I)) (t := (univ : Finset X))]
  simp_rw [hp]
  exact Finset.sum_comm

end Grouping

noncomputable def groupScore {n : ℕ} {I : Type*} [DecidableEq I]
    (part : Three → I) (hn : 0 < n) (g : Strategy n)
    (T : Three →ₗ[Bit] Observations n) (y z : Observations n)
    (i : I) (x : Word n) (a b : Label) : ℝ :=
  ∑ u, if part u = i then slotScore hn g T y z u x a b else 0

/-- A covering group price implies the required 7/8 product deficit
on these actual extensions, with a single shared physical output hat. -/
theorem physical_deficit {n : ℕ} {I : Type*} [Fintype I] [DecidableEq I]
    (part : Three → I) (hn : 0 < n) (g : Strategy n)
    (T : Three →ₗ[Bit] Observations n) (y z : Observations n)
    (P Q : Word n → Label → ℝ) (pMax qMax : Word n → ℝ)
    (price : I → ℝ) (cap : I → Word n → ℝ)
    (hy : 16/5 < Anchor.exterior (halfRange hn g) T y)
    (hz : 16/5 < Anchor.exterior (halfRange hn g) T z)
    (hp : Anchor.exterior (halfRange hn g) T y ≤ mean (Word n)
      (fun x => P x (selectedLabel (extend T y) (g x))))
    (hq : Anchor.exterior (halfRange hn g) T z ≤ mean (Word n)
      (fun x => Q x (selectedLabel (extend T z) (g x))))
    (hs : ∀ i x a b, Compatible a b →
      groupScore part hn g T y z i x a b - price i * loss P Q pMax qMax x a b ≤ cap i x)
    (hw : (1/2 : ℝ) ≤ ∑ i, price i)
    (hc : (∑ i, (mean (Word n) (cap i) + price i * ((7/4) *
      (mean (Word n) pMax + mean (Word n) qMax - 2*(16/5))))) ≤ 16/5) :
    (7/8) * ((Anchor.exterior (halfRange hn g) T y-16/5) +
      (Anchor.exterior (halfRange hn g) T z-16/5)) ≤ 16/5 - Anchor.exterior (halfRange hn g) T (y+z) := by
  apply deficit_of_joint_prices Compatible _ _ (fun x => actual_compatible T y z (g x))
    P Q pMax qMax (groupScore part hn g T y z) price cap (16/5) _ _ _ hy hz hp hq _ hs hw hc
  rw [actual_product_exterior hn g T y z]
  exact (group_means part (fun u x => slotScore hn g T y z u x
    (selectedLabel (extend T y) (g x)) (selectedLabel (extend T z) (g x)))).symm

end Levine.Product
