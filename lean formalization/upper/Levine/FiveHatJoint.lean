import Levine.FiveHatPairedPhysical
import Levine.FiveHatExclusionPhysical

/-! Two normalized cyclic charts observe the same physical output hat.
Their four-bit frequencies must agree on the common three-dimensional
anchor. The two fifth input hats may coincide or be different. -/

namespace Levine.FiveHats.Joint

open FiniteGame Finset Certificate
open Distinct (Label)
open Exclusions (Slot)
open scoped BigOperators

abbrev Vertex := Fin 6
abbrev Six := Fin 64

def sixCode : Word 6 ≃ Six where
  toFun x := ⟨∑ i, if x i then 2^i.val else 0,
    (by decide +kernel : ∀ y : Word 6, (∑ i, if y i then 2^i.val else 0) < 64) x⟩
  invFun x j := x.val.testBit j.val
  left_inv := by decide +kernel
  right_inv := by decide +kernel

def indicator (b : Bool) : ℤ := if b then 1 else 0

/-- The basis records the three raw four-bit vectors which represent
the original anchor coordinates. The vertex positions are in the
union of the old four hats and the two possible fifth hats. -/
structure View where
  second : Bool
  basis : Fin 3 → Label
  position : Head → Head
  reverse : Bool
  shift : Fin 8

def View.shape (d : View) : Fin 3 := if d.second then 1 else 0

def View.place (d : View) (fresh : Bool) (i : Head) : Vertex :=
  if fresh && (d.position i).val = 4 then 5 else ⟨(d.position i).val, by omega⟩

def View.word (d : View) (fresh : Bool) (x : Word 6) : FlipPattern :=
  FiveHatAnchor.code (fun i => (x (d.place fresh i)).xor d.reverse)

def View.old (d : View) (r : Label) : ℕ :=
  let digit := fun i => (SevenHat.oddDot r.val (d.basis i).val).toNat
  (digit 0 + 2*digit 1 + 4*digit 2) ^^^ d.shift.val

def View.score (d : View) (fresh : Bool) (t : Slot) (x : Word 6) (r : Label) : ℤ :=
  Exclusions.exterior d.shape t (d.word fresh x) r

def localCoeff (s : Fin 3) (t : Slot) (r : Label) (i : Head) : ℤ :=
  ∑ v : Slot, if SevenHat.oddDot (t.val+1) (v.val+1) then
    (if (Exclusions.edge s v).1 = i then Exclusions.phase r v else 0) -
    (if (Exclusions.edge s v).2 = i then Exclusions.phase r v else 0) else 0

theorem sum_localCoeff (s : Fin 3) (t : Slot) (r : Label) : (∑ i, localCoeff s t r i) = 0 := by
  unfold localCoeff
  rw [sum_comm]
  apply sum_eq_zero
  intro v _
  by_cases h : SevenHat.oddDot (t.val+1) (v.val+1) <;> simp [h, Finset.sum_sub_distrib]

theorem exterior_linear (s : Fin 3) (t : Slot) (x : FlipPattern) (r : Label) :
    Exclusions.exterior s t x r = ∑ i, localCoeff s t r i * Exclusions.bit x i := by
  unfold localCoeff Exclusions.exterior
  simp_rw [Finset.sum_mul]
  rw [Finset.sum_comm (s := (univ : Finset Head))]
  apply sum_congr rfl
  intro v _
  by_cases h : SevenHat.oddDot (t.val+1) (v.val+1)
  · simp [h, sub_mul, ite_mul, Finset.sum_sub_distrib]
    ring
  · simp [h]

def View.orientation (d : View) : ℤ := if d.reverse then -1 else 1

def View.coeff (d : View) (fresh : Bool) (t : Slot) (r : Label) (j : Vertex) : ℤ :=
  ∑ i, if d.place fresh i = j then d.orientation * localCoeff d.shape t r i else 0

theorem View.score_linear (d : View) (fresh : Bool) (t : Slot) (x : Word 6) (r : Label) :
    d.score fresh t x r = ∑ j, d.coeff fresh t r j * indicator (x j) := by
  simp only [score, exterior_linear, coeff, Finset.sum_mul, ite_mul, zero_mul]
  rw [Finset.sum_comm (s := (univ : Finset Vertex))]
  simp only [Finset.sum_ite_eq, mem_univ, ↓reduceIte]
  have hb (i : Head) : Exclusions.bit (d.word fresh x) i =
      indicator ((x (d.place fresh i)).xor d.reverse) := by
    exact FiveHatAnchor.bit_code _ _
  simp only [hb]
  cases he : d.reverse
  · simp [orientation, he]
  · have hf (b : Bool) : indicator (b.xor true) = 1 - indicator b := by cases b <;> decide
    simp only [hf, mul_sub, mul_one, Finset.sum_sub_distrib, sum_localCoeff, zero_sub,
      orientation, he, ↓reduceIte, neg_mul, one_mul, Finset.sum_neg_distrib]

structure Pair where
  left : View
  right : View
  fresh : Bool

def Pair.sameOld (q : Pair) (r k : Label) : Prop := q.left.old r = q.right.old k
instance (q : Pair) (r k : Label) : Decidable (q.sameOld r k) := inferInstanceAs (Decidable (_ = _))

/-- Four positions suffice. A missing position has zero weight. -/
abbrev Cuts := Fin 4 → Option (Bool × Slot)

def count (c : Cuts) : ℤ := ∑ t, if (c t).isSome then 1 else 0

def Pair.selected (q : Pair) (c : Cuts) (x : Word 6) (r k : Label) : ℤ :=
  ∑ t, match c t with
  | none => 0
  | some (false,j) => q.left.score false j x r
  | some (true,j) => q.right.score q.fresh j x k

def Pair.coeff (q : Pair) (c : Cuts) (r k : Label) (i : Vertex) : ℤ :=
  ∑ t, match c t with
  | none => 0
  | some (false,j) => q.left.coeff false j r i
  | some (true,j) => q.right.coeff q.fresh j k i

theorem Pair.selected_linear (q : Pair) (c : Cuts) (x : Word 6) (r k : Label) :
    q.selected c x r k = ∑ i, q.coeff c r k i * indicator (x i) := by
  simp only [selected, coeff, Finset.sum_mul]
  rw [Finset.sum_comm (s := (univ : Finset Vertex))]
  apply sum_congr rfl
  intro t _
  cases ht : c t with
  | none => simp
  | some b => obtain ⟨v,j⟩ := b; cases v <;> exact View.score_linear _ _ _ _ _

end Levine.FiveHats.Joint
