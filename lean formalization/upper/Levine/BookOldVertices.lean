import Levine.BookOldEdges
import Levine.BookSeatings

/-! The two independent local numberings can be compared using an
endpoint of any old directed edge. Two endpoints with different
equality patterns exclude an entire pair of templates. For a surviving
pair the named old endpoints supply the fixed part of the seating. -/

namespace Levine.BookPair

open Anchor CutSpace GraphRelabel QuotientBridge Terminal
open scoped Classical

abbrev Endpoint := Fin 30

def Endpoint.slot (i : Endpoint) : Slot := Fin.ofNat 15 (i.val/2)

def Endpoint.old (axis : Fin 3) (i : Endpoint) : Bool :=
  !(SevenHat.oddDot (normal axis).val (i.slot.val+1))

def Endpoint.hat (i : Endpoint) (C : Chart) (last : ℕ) : Fin (last+1) :=
  let edge := C.rawEdge last i.slot
  if i.val.testBit 0 then edge.2 else edge.1

private theorem old_level : ∀ a i,Endpoint.old a i=true → Triangle.decode (normal a) (numbered i.slot).val=0 := by
  decide +kernel

def SharedVertices {m p q} (axis : Fin 3) (C D : Chart)
    (e : Fin (p+1) ↪ Fin m) (f : Fin (q+1) ↪ Fin m) : Prop :=
  ∀ i : Endpoint,i.old axis=true → e (i.hat C p)=f (i.hat D q)

theorem shared_vertices {m k l} (c d : Change) (a : Sites k ↪ Fin m) (b : Sites l ↪ Fin m)
    (al : CorePrices.aligned (Books.core k) (Books.core l) c d a b) {C D : Chart} {p q : ℕ}
    (e : Fin (p+1) ↪ Fin m) (f : Fin (q+1) ↪ Fin m) (L R : Four ≃ₗ[Bit] Four) (axis : Fin 3)
    (level : ∀ w,Triangle.decode (normal axis) (L w)=w.2) (old : ∀ u : Three,L (u,0)=R (u,0))
    (P : ChartMatch k c L a C p e) (Q : ChartMatch l d R b D q f) : SharedVertices axis C D e f := by
  intro i hi
  have eq := shared_old_edges c d a b al e f L R axis level old P Q i.slot (old_level axis i hi)
  unfold Endpoint.hat
  split <;> first | exact congrArg Prod.snd eq | exact congrArg Prod.fst eq

def mismatch (axis : Fin 3) (C D : Chart) (p q : ℕ) (i j : Endpoint) : Bool :=
  i.old axis && j.old axis && ((i.hat C p == j.hat C p) != (i.hat D q == j.hat D q))

theorem excludes_mismatch {m p q} {axis : Fin 3} {C D : Chart}
    {e : Fin (p+1) ↪ Fin m} {f : Fin (q+1) ↪ Fin m} (shared : SharedVertices axis C D e f)
    (i j : Endpoint) (different : mismatch axis C D p q i j=true) : False := by
  obtain ⟨h,miss⟩ := Bool.and_eq_true_iff.mp different
  obtain ⟨hi,hj⟩ := Bool.and_eq_true_iff.mp h
  have eq : (i.hat C p=j.hat C p) ↔ (i.hat D q=j.hat D q) :=
    ⟨fun v => f.injective ((shared i hi).symm.trans ((congrArg e v).trans (shared j hj))),
      fun v => e.injective ((shared i hi).trans ((congrArg f v).trans (shared j hj).symm))⟩
  have bits : (i.hat C p==j.hat C p)=(i.hat D q==j.hat D q) := Bool.eq_iff_iff.mpr (by simpa only [beq_iff_eq] using eq)
  rw [bits,bne_self_eq_false] at miss
  contradiction

def namesFirst (axis : Fin 3) (C D : Chart) (p q k : ℕ) (names : Fin k → Endpoint) : Bool :=
  (List.finRange k).all fun j =>
    let i := names j
    i.old axis && ((i.hat C p).val==j.val) && ((i.hat D q).val==j.val)

/-- Every further sharing, including the case in which both books
use exactly the same hats, occurs in the finite list of seatings. -/
theorem seat_shared {m p q k} {axis : Fin 3} {C D : Chart}
    {e : Fin (p+1) ↪ Fin m} {f : Fin (q+1) ↪ Fin m}
    (h₁ : k≤p+1) (h₂ : k≤q+1) (shared : SharedVertices axis C D e f)
    (names : Fin k → Endpoint) (check : namesFirst axis C D p q k names=true) :
    ∃ w ∈ Seatings.all (p+1) (q+1) k h₁, let r := Seatings.decode (q+1) w
      ∃ g : Fin (p+1+(Seatings.fresh r).card) ↪ Fin m,
        (∀ i,g (Seatings.leftHat r i)=e i) ∧ ∀ j,g (Seatings.rightHat r j)=f j := by
  apply Seatings.all_overlaps h₁ h₂ e f
  intro j
  obtain ⟨left,right⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp check j (List.mem_finRange j))
  obtain ⟨old,hleft⟩ := Bool.and_eq_true_iff.mp left
  have eq := shared (names j) old
  have hi : (names j).hat C p=⟨j.val,lt_of_lt_of_le j.isLt h₁⟩ := Fin.ext (beq_iff_eq.mp hleft)
  have hj : (names j).hat D q=⟨j.val,lt_of_lt_of_le j.isLt h₂⟩ := Fin.ext (beq_iff_eq.mp right)
  rwa [hi,hj] at eq

end Levine.BookPair
