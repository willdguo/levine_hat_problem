import Levine.CutSpace
import Mathlib.Data.Fin.VecNotation

/-! The eleven quotient coordinates used in the exhaustive census. Subtract
the unique character having the four given bits at the coordinate axes,
then keep the other eleven bits. A linear map sends uniform input words to
the uniform law on its image because each fiber is a translate of its kernel. -/

namespace Levine.QuotientBridge

open Finset Anchor FiniteGame CutSpace
open scoped BigOperators

abbrev Coordinates := Fin 11 → Bit

def pointOfNat (n : ℕ) : Four :=
  (fun i ↦ if n.testBit i.val then 1 else 0, if n.testBit 3 then 1 else 0)

def freeCode : Fin 11 → ℕ := ![3, 5, 6, 7, 9, 10, 11, 12, 13, 14, 15]

def free (j : Fin 11) : Point :=
  ⟨pointOfNat (freeCode j), (by decide : ∀ j : Fin 11, pointOfNat (freeCode j) ≠ 0) j⟩
def basisPoint (i : Fin 4) : Point :=
  ⟨pointOfNat (2 ^ i.val), (by decide : ∀ i : Fin 4, pointOfNat (2 ^ i.val) ≠ 0) i⟩

def idx (v : Point) : ℕ :=
  (v.1.1 0).val + 2 * (v.1.1 1).val + 4 * (v.1.1 2).val + 8 * v.1.2.val

def freeIndex (v : Point) : Option (Fin 11) :=
  match idx v with
  | 3 => some 0 | 5 => some 1 | 6 => some 2 | 7 => some 3 | 9 => some 4
  | 10 => some 5 | 11 => some 6 | 12 => some 7 | 13 => some 8 | 14 => some 9
  | 15 => some 10 | _ => none

theorem slots_exhaustive : ∀ v : Point, (∃ i, basisPoint i = v) ∨ (∃ i, free i = v) := by decide
@[simp] theorem freeIndex_basis : ∀ i, freeIndex (basisPoint i) = none := by decide
@[simp] theorem freeIndex_free : ∀ j, freeIndex (free j) = some j := by decide

def axisValues : (Point → Bit) →ₗ[Bit] Four where
  toFun z := (fun i ↦ z (basisPoint i.castSucc), z (basisPoint 3))
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem dot_symm (u v : Four) : dot u v = dot v u := by simp [dot, mul_comm]
theorem dot_add (a b v : Four) : dot (a + b) v = dot a v + dot b v := by
  rw [dot_symm (a+b), ← linear_apply, map_add]
  simp [dot_symm v]
theorem dot_smul (k : Bit) (a v : Four) : dot (k • a) v = k • dot a v := by
  rw [dot_symm (k • a), ← linear_apply, map_smul]
  simp [dot_symm v]

theorem dot_axes (z : Point → Bit) (i : Fin 4) : dot (axisValues z) (basisPoint i) = z (basisPoint i) := by
  have h : ∀ (t : Four) (i : Fin 4), dot t (basisPoint i) =
      if h : i.val < 3 then t.1 ⟨i.val, h⟩ else t.2 := by decide
  rw [h]
  fin_cases i <;> rfl

/-- The linear quotient map on all fifteen-bit masks. -/
def coordinates : (Point → Bit) →ₗ[Bit] Coordinates where
  toFun z j := z (free j) + dot (axisValues z) (free j)
  map_add' a b := by ext j; simp [dot_add]; ring
  map_smul' k z := by ext j; simp [dot_smul, mul_add]

/-- The unique representative with the four information positions equal
to zero. -/
def zeroSection (q : Coordinates) (v : Point) : Bit :=
  match freeIndex v with
  | none => 0
  | some j => q j

theorem zeroSection_coordinates (z : Point → Bit) (v : Point) :
    zeroSection (coordinates z) v = z v + dot (axisValues z) v := by
  rcases slots_exhaustive v with ⟨i, rfl⟩ | ⟨j, rfl⟩
  · have h : ∀ a : Bit, 0 = a + a := by decide
    simpa only [zeroSection, freeIndex_basis, dot_axes] using h (z (basisPoint i))
  · simp [zeroSection, coordinates]

def bits (z : Point → Bit) : Point → Bool := fun v ↦ decide (z v ≠ 0)
def shift (m : Point → Bool) (t : Four) : Point → Bool := fun v ↦ m v != member t v

theorem distance_shift (m : Point → Bool) (t u : Four) :
    distance (shift m t) u = distance m (t+u) := by
  have h : ∀ (a : Bool) (b c : Bit),
    ((a != decide (b ≠ 0)) != decide (c ≠ 0)) = (a != decide (b+c ≠ 0)) := by decide
  simp only [distance, shift, member, dot_add, h]

theorem leader_shift (m : Point → Bool) (t : Four) : leader (shift m t) = leader m := by
  have lower (a : Point → Bool) : leader a ≤ leader (shift a t) := by
    apply Finset.le_inf'
    intro u _
    rw [distance_shift]
    exact Finset.inf'_le _ (mem_univ (t+u))
  apply le_antisymm _ (lower m)
  have ht : shift (shift m t) t = m := by
    funext v
    have hb : ∀ a b : Bool, ((a != b) != b) = a := by decide
    exact hb _ _
  simpa only [ht] using lower (shift m t)

theorem leader_coordinates (z : Point → Bit) :
    leader (bits (zeroSection (coordinates z))) = leader (bits z) := by
  have hm : bits (zeroSection (coordinates z)) = shift (bits z) (axisValues z) := by
    funext v
    have hb : ∀ a b : Bit, decide (a+b ≠ 0) = (decide (a ≠ 0) != decide (b ≠ 0)) := by decide
    simp only [bits, zeroSection_coordinates, shift, member, hb]
  rw [hm, leader_shift]

def cutMap {n : ℕ} (i j : Point → Fin n) : Observations n →ₗ[Bit] (Point → Bit) :=
  LinearMap.pi (fun v ↦ (LinearMap.proj (i v) : Observations n →ₗ[Bit] Bit) + LinearMap.proj (j v))

def projected {n : ℕ} (i j : Point → Fin n) : Observations n →ₗ[Bit] Coordinates :=
  coordinates.comp (cutMap i j)

theorem bits_cutMap {n : ℕ} (i j : Point → Fin n) (x : Observations n) :
    bits (cutMap i j x) = active i j (physicalWord n x) := by
  have hb : ∀ a b : Bit, decide (a+b ≠ 0) = (bitToHat a != bitToHat b) := by decide
  funext v
  exact hb _ _

section UniformImage

variable {V U : Type*} [AddCommGroup V] [Module Bit V] [Fintype V]
  [AddCommGroup U] [Module Bit U]

noncomputable def rangeSum (F : V →ₗ[Bit] U) (w : U → ℤ) : ℤ := by
  classical
  exact ∑ q : LinearMap.range F, w q.1

theorem uniform_image_sum (F : V →ₗ[Bit] U) (w : U → ℤ) :
    (∑ x, w (F x)) = (Nat.card (LinearMap.ker F) : ℤ) * rangeSum F w := by
  classical
  let f := F.rangeRestrict
  rw [← Finset.sum_fiberwise (univ : Finset V) f (fun x ↦ w (F x))]
  unfold rangeSum
  rw [Finset.mul_sum]
  apply sum_congr rfl
  intro q _
  obtain ⟨z, hz⟩ := q.2
  let s := univ.filter (fun x ↦ f x = q)
  have hx {x : V} (h : x ∈ s) : F x = q.1 :=
    congrArg Subtype.val (Finset.mem_filter.mp h).2
  let e : (↥s) ≃ (LinearMap.ker F) :=
    { toFun := fun x ↦ ⟨x.1 - z, by
        change F (x.1 - z) = 0
        rw [map_sub, hx x.2, hz, sub_self]⟩
      invFun := fun k ↦ ⟨k.1 + z, by
        apply mem_filter.mpr
        refine ⟨mem_univ _, Subtype.ext ?_⟩
        change F (k.1+z) = q.1
        rw [map_add, k.2, zero_add, hz]⟩
      left_inv := fun x ↦ Subtype.ext (sub_add_cancel x.1 z)
      right_inv := fun k ↦ Subtype.ext (add_sub_cancel_right k.1 z) }
  have hc : s.card = Nat.card (LinearMap.ker F) := by
    simpa [Nat.card_eq_fintype_card] using Fintype.card_congr e
  change (∑ x ∈ s, w (F x)) = _
  calc
    (∑ x ∈ s, w (F x)) = ∑ _x ∈ s, w q.1 := sum_congr rfl fun x h ↦ congrArg w (hx h)
    _ = _ := by simp [hc]

theorem uniform_image_strict (F : V →ₗ[Bit] U) (w : U → ℤ)
    (h : 2 * ∑ x, w (F x) < 7 * (Fintype.card V : ℤ)) :
    2 * rangeSum F w < 7 * (Nat.card (LinearMap.range F) : ℤ) := by
  classical
  have hc : (Fintype.card V : ℤ) =
      (Nat.card (LinearMap.ker F) : ℤ) * (Nat.card (LinearMap.range F) : ℤ) := by
    simpa only [rangeSum, sum_const, card_univ, nsmul_eq_mul, mul_one,
      ← Nat.card_eq_fintype_card] using uniform_image_sum F (fun _ ↦ (1 : ℤ))
  rw [uniform_image_sum] at h
  have hk : 0 < (Nat.card (LinearMap.ker F) : ℤ) := by
    rw [Nat.card_eq_fintype_card]; exact_mod_cast Fintype.card_pos (α := (LinearMap.ker F))
  apply (mul_lt_mul_iff_right₀ hk).mp
  rw [hc] at h
  linarith

end UniformImage

theorem quotient_screen_of_distance {n : ℕ} (i j : Point → Fin n)
    (hh : 2 * (∑ x, leader (active i j x)) < 7 * (wordCount n : ℤ)) :
    let F := projected i j
    2 * rangeSum F (fun q ↦ leader (bits (zeroSection q))) <
      7 * (Nat.card (LinearMap.range F) : ℤ) := by
  apply uniform_image_strict
  change 2 * (∑ x, leader (bits (zeroSection (coordinates (cutMap i j x))))) < _
  simp_rw [leader_coordinates, bits_cutMap]
  rw [Equiv.sum_comp (physicalWord n) (fun w ↦ leader (active i j w)), observation_count]
  exact hh

theorem physical_quotient_screen {n : ℕ} (hn : 0 < n) (g : Strategy n)
    {T : Three →ₗ[Bit] Observations n} (hT : Maximizes (halfRange hn g) T)
    (y : Observations n) (hh : (16 / 5 : ℝ) < exterior (halfRange hn g) T y) :
    let S := extend T y
    let F := projected (head hn g S) (tail hn g S)
    2 * rangeSum F (fun q ↦ leader (bits (zeroSection q))) <
      7 * (Nat.card (LinearMap.range F) : ℤ) :=
  quotient_screen_of_distance _ _ (physical_distance_screen hn g hT y hh)

end Levine.QuotientBridge
