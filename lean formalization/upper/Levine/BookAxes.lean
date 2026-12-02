import Levine.BookModels

/-! The book search groups the fifteen possible old hyperplanes into
three cases. A change of basis on the seven pairs fixes the center
direction and carries the old hyperplane to one of the three axes. -/

namespace Levine.Books

open Terminal

/-- The columns specify an invertible three-bit change of basis. -/
structure Axis where
  normal : Fin 16
  a : Fin 8
  b : Fin 8
  c : Fin 8

def axes : Slot → Axis := ![
  ⟨1,1,2,4⟩,⟨2,1,2,4⟩,⟨3,1,2,4⟩,⟨3,2,1,4⟩,⟨3,1,3,4⟩,
  ⟨1,2,1,4⟩,⟨1,1,3,4⟩,⟨1,2,4,1⟩,⟨1,1,2,5⟩,⟨3,2,4,1⟩,
  ⟨3,1,2,5⟩,⟨3,2,1,5⟩,⟨3,1,3,5⟩,⟨1,2,1,5⟩,⟨1,1,3,5⟩]

def Axis.rotate (A : Axis) (t : Fin 8) : Fin 8 := Fin.ofNat 8
  ((if t.val.testBit 0 then A.a.val else 0) ^^^ (if t.val.testBit 1 then A.b.val else 0) ^^^
    (if t.val.testBit 2 then A.c.val else 0))

/-- The centers of the seven paired directions form the complement
of zero in the span of the four-bit words 1, 4, and 8. The other
member of each pair differs by the center-edge direction 6. -/
def direction (pair : Fin 8) (second : Bool) : Fin 16 :=
  Fin.ofNat 16 (((pair.val &&& 1) + 2*(pair.val &&& 6)) ^^^ (if second then 6 else 0))

def Axis.lift (A : Axis) (v : Fin 16) : Fin 16 :=
  let side := v.val.testBit 1
  let w := v.val ^^^ (if side then 6 else 0)
  let t := Fin.ofNat 8 ((w &&& 1)+((w >>> 1) &&& 6))
  direction (A.rotate t) side

set_option maxRecDepth 8192
set_option maxHeartbeats 1600000

theorem three_axes : ∀ n : Slot,
    (axes n).normal ∈ ([1,2,3] : List (Fin 16)) ∧
    Function.Bijective (axes n).lift ∧ (axes n).lift 6=6 ∧
    (∀ t b, (axes n).lift (direction t b)=direction ((axes n).rotate t) b) ∧
    (∀ v, SevenHat.oddDot (n.val+1) v.val =
      SevenHat.oddDot (axes n).normal.val ((axes n).lift v).val) := by
  decide +kernel

theorem lift_linear : ∀ (n : Slot) (v w : Fin 16),
    (axes n).lift (Fin.ofNat 16 (v.val ^^^ w.val)) =
      Fin.ofNat 16 (((axes n).lift v).val ^^^ ((axes n).lift w).val) := by decide +kernel

end Levine.Books
