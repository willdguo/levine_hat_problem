import Levine.BookAxes
import Levine.BookPhysicalSigns
import Levine.SevenProductPrice

/-! Each normalized book has two hubs and seven ordered pairs of leaves.
The six-bit weights and five-bit vertex labels are stored in integers.
A joint state names the left frequency and chooses one of the two
right frequencies with the same restriction to the old hyperplane. -/

namespace Levine.BookPair
open Anchor CutSpace FiniteGame SevenProduct
open scoped BigOperators Classical

structure Chart where
  vertices : ℕ
  weights : ℕ
  deriving DecidableEq, Repr

/-- The number of vertices is one more than `last`. The axis codes zero,
one and two denote the normals one, two and three, respectively. -/
structure Diagram where
  last : ℕ
  axis : Fin 3
  left : Chart
  right : Chart
  deriving DecidableEq, Repr

def Diagram.count (D : Diagram) := D.last+1

def Chart.vertex (C : Chart) (j : ℕ) : ℕ := (C.vertices >>> (5*j))%32

def Chart.weight (C : Chart) (t : Fin 7) : ℤ := (C.weights >>> (6*t.val))%64

def Chart.hat (C : Chart) (last j : ℕ) : Fin (last+1) := Fin.ofNat (last+1) (C.vertex j)

def normal (a : Fin 3) : Code := ⟨a.val+1,by omega⟩

def slot : Fin 3 → Square → Code := ![
  ![0,2,4,6,8,10,12,14], ![0,1,4,5,8,9,12,13], ![0,3,4,7,8,11,12,15]]

def leftLabel (i : State) : Code := Fin.ofNat 16 i.val

def rightLabel (a : Fin 3) (i : State) : Code :=
  if i.val<16 then leftLabel i else SevenProduct.xor (leftLabel i) (normal a)

def sign (a : Fin 3) (u : Square) (i : State) : ℤ :=
  Books.Signs.codeSign (leftLabel i) (rightLabel a i) (slot a u)

def character (r v : Code) : ℤ := if SevenHat.oddDot r.val v.val then -1 else 1

def dir (t : Fin 7) (second : Bool) : Code := Books.direction ⟨t.val+1,by omega⟩ second

def Chart.score (C : Chart) {last : ℕ} (w : Word (last+1)) (r : Code) : ℤ :=
  ∑ t : Fin 7, C.weight t * (
    (indicator (w (C.hat last 1)) - indicator (w (C.hat last (2*(t.val+1))))) * character r (dir t false) +
    (indicator (w (C.hat last 0)) - indicator (w (C.hat last (2*(t.val+1)+1)))) * character r (dir t true))

def Diagram.raw (D : Diagram) (w : Word D.count) (i : State) : ℤ :=
  D.left.score w (leftLabel i) + D.right.score w (rightLabel D.axis i)

theorem states (a : Fin 3) (r s : Code) (h : r=s ∨ s=SevenProduct.xor r (normal a)) :
    ∃ i : State,leftLabel i=r ∧ rightLabel a i=s :=
  (by decide +kernel : ∀ (a : Fin 3) (r s : Code),
    r=s ∨ s=SevenProduct.xor r (normal a) → ∃ i : State,leftLabel i=r ∧ rightLabel a i=s) a r s h

theorem old_slots : ∀ a : Fin 3, Function.Injective (slot a) ∧
    ∀ v : Code,SevenHat.oddDot (normal a).val v.val=false ↔ ∃ u : Square,slot a u=v := by decide +kernel

def flipped (b : Bool) (v : Bool) : Bool := if b then !v else v

/-- A physical placement reads one of the two possible right frequencies.
A fixed permutation and eight fixed orientations transport its product arrows. -/
structure Realizes (D : Diagram) {m : ℕ} (d : ℕ) (p q : Word m → Code → ℤ) where
  hats : Fin D.count ↪ Fin m
  complement : Bool
  slots : Square ≃ Square
  reversed : Square → Bool
  frequency : State → State
  score_eq : ∀ w i,42*(p w (first i)+q w (second i)) =
    d*D.raw (fun j => flipped complement (w (hats j))) (frequency i)
  sign_eq : ∀ u i,phase (slots u) i=(if reversed u then -1 else 1)*sign D.axis u (frequency i)

end Levine.BookPair
