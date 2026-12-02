import Levine.FiveHatThirdData
import Levine.FiveHatCells

/-! Two merged five-hat charts may use different edge records. The
common three-bit frequency restricts the two four-bit labels, and
the joint score is a linear expression in the six input bits. -/

namespace Levine.FiveHats.Third.Mixed

open FiniteGame Finset Joint
open Distinct (Label)
open Exclusions (Slot)
open scoped BigOperators

abbrev Kind := Fin 14

def older (k : Kind) : Bool := decide (k.val<10)
def second (k : Kind) : Bool := decide (5≤k.val ∧ k.val<10)
def oldIndex (k : Kind) : Fin 5 := ⟨k.val%5,Nat.mod_lt _ (by decide)⟩
def newIndex (k : Kind) : Third.Normal := (![0,1,3,6] : Fin 4→Third.Normal) ⟨(k.val-10)%4,Nat.mod_lt _ (by decide)⟩

def shape (k : Kind) : Fin 3 := if older k then cycleShape (second k) else 2
def normal (k : Kind) : Label := if older k then Paired.mergedNormal (oldIndex k) else Third.normal (newIndex k)
def refs (k : Kind) (i : Head) : Label := if older k then Paired.rawLabel (second k) i else Third.labels i
def shared (k : Kind) : Head × Head :=
  if older k then Paired.sharedPair (second k) (oldIndex k) else (Third.pair (newIndex k)).getD (0,0)

def member (k : Kind) (first : Bool) : Head := if first then (shared k).1 else (shared k).2

private def reflected (w : FlipPattern) : FlipPattern :=
  (#[0,16,8,24,4,20,12,28,2,18,10,26,6,22,14,30,1,17,9,25,5,21,13,29,3,19,11,27,7,23,15,31] : Array FlipPattern)[w.val]!

theorem reflected_word : ∀ x, reflected (Third.graphWord x)=x := by decide +kernel

def cell (k : Kind) (w : FlipPattern) : Option Head :=
  let a := if older k then referenceCell (second k) (cyclicWord (second k) w)
    else rawCell (template (newIndex k)) (reflected w)
  if h : a<5 then some ⟨a,h⟩ else none

structure Side where
  kind : Kind
  frame : View

def Side.score (d : Side) (fresh : Bool) (t : Slot) (x : Word 6) (r : Label) : ℤ :=
  Exclusions.exterior (shape d.kind) t (d.frame.word fresh x) r

def Side.coeff (d : Side) (fresh : Bool) (t : Slot) (r : Label) (j : Vertex) : ℤ :=
  ∑ i, if d.frame.place fresh i=j then d.frame.orientation*localCoeff (shape d.kind) t r i else 0

theorem Side.score_linear (d : Side) (fresh : Bool) (t : Slot) (x : Word 6) (r : Label) :
    d.score fresh t x r = ∑ j, d.coeff fresh t r j * indicator (x j) := by
  simp only [score, exterior_linear, coeff, Finset.sum_mul, ite_mul, zero_mul]
  rw [Finset.sum_comm (s := (univ : Finset Vertex))]
  simp only [Finset.sum_ite_eq, mem_univ, ↓reduceIte]
  have hb (i : Head) : Exclusions.bit (d.frame.word fresh x) i =
      indicator ((x (d.frame.place fresh i)).xor d.frame.reverse) := by
    exact FiveHatAnchor.bit_code _ _
  simp only [hb]
  cases he : d.frame.reverse
  · simp [View.orientation, he]
  · have hf (b : Bool) : indicator (b.xor true) = 1 - indicator b := by cases b <;> decide
    simp only [hf, mul_sub, mul_one, Finset.sum_sub_distrib, sum_localCoeff, zero_sub,
      View.orientation, he, ↓reduceIte, neg_mul, one_mul, Finset.sum_neg_distrib]

structure Pair where
  left : Side
  right : Side
  fresh : Bool

def Pair.sameOld (q : Pair) (r u : Label) : Prop := q.left.frame.old r = q.right.frame.old u
instance (q : Pair) (r u : Label) : Decidable (q.sameOld r u) := inferInstanceAs (Decidable (_ = _))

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
  | some b => obtain ⟨v,j⟩ := b; cases v <;> exact Side.score_linear _ _ _ _ _

def Side.sharedKey (s : Side) : ℕ := s.frame.old (refs s.kind (member s.kind true))

def Side.inCell (s : Side) (fresh : Bool) (x : Word 6) (first : Bool) : Prop :=
  cell s.kind (s.frame.word fresh x) = some (member s.kind first)

instance (s : Side) (fresh : Bool) (x : Word 6) (first : Bool) : Decidable (s.inCell fresh x first) :=
  inferInstanceAs (Decidable (_ = _))

/-- Only the two repeated-frequency cells must agree. The other
three physical output frequencies are flipped as unsplit classes. -/
def Pair.Aligned (q : Pair) : Prop := q.fresh=false ∧ q.left.sharedKey=q.right.sharedKey ∧
  ∃ swap : Bool, ∀ x b, q.left.inCell false x b ↔ q.right.inCell q.fresh x (b.xor swap)

end Levine.FiveHats.Third.Mixed
