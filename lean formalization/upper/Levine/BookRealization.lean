import Levine.BookScoreTransport
import Levine.BookFrameSigns

/-! Assemble the exact score and phase correspondence required by the
numerical book price. The hypotheses are comparisons of raw edge data
and fixed chart orientations. -/

namespace Levine.BookPair

open Anchor CutSpace FiniteGame SevenProduct
open scoped BigOperators Classical
open Books.Signs (BookSlot frameBit frameSlots CommonOld)

private theorem in_plane (a : Fin 3) (u : Square) : SevenHat.oddDot (normal a).val (slot a u).val=false :=
  ((old_slots a).2 _).mpr ⟨u,rfl⟩

noncomputable def standardSlots (a : Fin 3) : Square ≃ BookSlot (normal a) :=
  Equiv.ofBijective (fun u => ⟨slot a u,in_plane a u⟩) ⟨fun _ _ eq => (old_slots a).1 (congrArg Subtype.val eq),by
    intro v
    obtain ⟨u,hu⟩ := ((old_slots a).2 v.val).mp v.property
    exact ⟨u,Subtype.ext hu⟩⟩

/-- The score scale is the product of the two physical dual weights.
The original joint state is transported once for all eight tests. -/
noncomputable def realizesOfMatches {m : ℕ} (D : Diagram) (k l : Books.Kind) (c d : GraphRelabel.Change)
    (a : Sites k → Fin m) (b : Sites l → Fin m) (hats : Fin D.count ↪ Fin m) (L R : Four ≃ₗ[Bit] Four)
    (level : ∀ w,Triangle.decode (normal D.axis) (L w)=w.2) (old : ∀ u : Three,L (u,0)=R (u,0))
    (one : ChartMatch k c L a D.left D.last hats) (two : ChartMatch l d R b D.right D.last hats)
    (reverse : d.reverseAll=c.reverseAll) (offsets : CommonOld (Triangle.decode (normal D.axis))
      (chartOffset c L) (chartOffset d R)) :
    let p := CorePrices.corePrice (Books.core k)
    let q := CorePrices.corePrice (Books.core l)
    Realizes D (q.m.normalWeight*p.m.normalWeight)
      (fun w r => (q.m.normalWeight:ℤ)*p.readScore (Gauge.ofChange c) a w r)
      (fun w s => (p.m.normalWeight:ℤ)*q.readScore (Gauge.ofChange d) b w s) := by
  let p := chartOffset c L
  let q := chartOffset d R
  let freqL := fun i => rawFrequency c L ((Gauge.ofChange c).read (first i))
  let freqR := fun i => rawFrequency d R ((Gauge.ofChange d).read (second i))
  have lift (i : State) := Books.Signs.state_in_frames c d (normal D.axis) L R level old p q offsets i
  have rep (i : State) : ∃ j,leftLabel j=freqL i ∧ rightLabel D.axis j=freqR i :=
    states D.axis _ _ (lift i).1
  let F (i : State) := Classical.choose (rep i)
  have coord (i : State) : leftLabel (F i)=freqL i ∧ rightLabel D.axis (F i)=freqR i := Classical.choose_spec (rep i)
  let E := frameSlots (normal D.axis) L R level old
  let pi := (standardSlots D.axis).trans E.symm
  let rev := fun u => decide (frameBit L R p q (pi u)≠0)
  refine { hats:=hats, complement:=c.reverseAll, slots:=pi, reversed:=rev, frequency:=F, score_eq:=?_, sign_eq:=?_ }
  · intro w i
    let P := CorePrices.corePrice (Books.core k)
    let Q := CorePrices.corePrice (Books.core l)
    let word := fun j => flipped c.reverseAll (w (hats j))
    have x : 42*P.readScore (Gauge.ofChange c) a w (first i)=
        (P.m.normalWeight:ℤ)*D.left.score word (freqL i) := one.score w (first i)
    have y : 42*Q.readScore (Gauge.ofChange d) b w (second i)=
        (Q.m.normalWeight:ℤ)*D.right.score word (freqR i) := by
      simpa only [reverse] using two.score w (second i)
    change 42*((Q.m.normalWeight:ℤ)*P.readScore (Gauge.ofChange c) a w (first i)+
      (P.m.normalWeight:ℤ)*Q.readScore (Gauge.ofChange d) b w (second i))=
      ((Q.m.normalWeight*P.m.normalWeight:ℕ):ℤ)*D.raw word (F i)
    rw [Diagram.raw,(coord i).1,(coord i).2,Nat.cast_mul]
    linear_combination (Q.m.normalWeight:ℤ)*x+(P.m.normalWeight:ℤ)*y
  · intro u i
    have pos : (E (pi u)).val=slot D.axis u := by
      change (E (E.symm (standardSlots D.axis u))).val=_
      rw [E.apply_symm_apply]
      rfl
    have h := (lift i).2 (pi u)
    change phase (pi u) i=hatCharacter (frameBit L R p q (pi u))*Books.Signs.codeSign
      (freqL i) (freqR i) (E (pi u)).val at h
    rw [pos] at h
    change phase (pi u) i=(if rev u then -1 else 1)*sign D.axis u (F i)
    rw [sign,(coord i).1,(coord i).2]
    have corrected : hatCharacter (frameBit L R p q (pi u))=(if rev u then -1 else 1) :=
      (by decide : ∀ b : Bit,hatCharacter b=(if decide (b≠0) then -1 else 1)) _
    rwa [corrected] at h

private def exchange (i : State) : State := Fin.ofNat 32 ((second i).val+16*((first i).val/8))

private theorem exchange_labels : ∀ i,first (exchange i)=second i ∧ second (exchange i)=first i ∧
    ∀ u,phase u (exchange i)=phase u i := by decide +kernel

/-- The archive may retain only one order of the two book names. A
physical swap preserves every product phase and adds the same two scores. -/
def Realizes.swap {m d : ℕ} {D : Diagram} {p q : Word m → Code → ℤ} (h : Realizes D d q p) :
    Realizes D d p q where
  hats := h.hats
  complement := h.complement
  slots := h.slots
  reversed := h.reversed
  frequency i := h.frequency (exchange i)
  score_eq w i := by
    have eq := h.score_eq w (exchange i)
    rw [(exchange_labels i).1,(exchange_labels i).2.1,add_comm (q w (second i))] at eq
    exact eq
  sign_eq u i := ((exchange_labels i).2.2 (h.slots u)).symm.trans (h.sign_eq u (exchange i))

end Levine.BookPair
