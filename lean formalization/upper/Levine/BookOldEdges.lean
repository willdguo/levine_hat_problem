import Levine.BookOrbitMoves

/-! Each of the seven directed old edges names the same two physical
hats in both normalized books. This includes the central edge joining
the hubs when its direction belongs to the old hyperplane. -/

namespace Levine.BookPair

open Anchor CutSpace GraphRelabel OldProfile QuotientBridge Terminal
open private matched_signs from Levine.BookOldCoordinates
open scoped Classical

def Chart.rawEdge (C : Chart) (last : ℕ) (s : Slot) : Fin (last+1) × Fin (last+1) :=
  match Books.pairOf s with
  | none => (C.hat last 0,C.hat last 1)
  | some (t,b) => C.testEdge last t b

private theorem raw_point : ∀ t b,(numbered (rawSlot t b)).val=pointOfNat (dir t b).val := by
  decide +kernel

private theorem raw_edge : ∀ k t b,(coreScreen (Books.core k)).edge (rawSlot t b)=physicalEdge k t b := by
  decide +kernel

private theorem slots : ∀ s : Slot,
    (Books.pairOf s=none → s=5) ∧ ∀ t b,Books.pairOf s=some (t,b) → s=rawSlot t b := by
  decide +kernel

private theorem center : ∀ t : Fin 7,
    pointOfNat (dir t false).val + pointOfNat (dir t true).val = (numbered 5).val := by
  decide +kernel

private theorem hub_heads : ∀ k t,
    (physicalEdge k t true).1=((coreScreen (Books.core k)).edge 5).1 ∧
    (physicalEdge k t false).1=((coreScreen (Books.core k)).edge 5).2 := by decide +kernel

private theorem ChartMatch.places {m k c L a C last} {e : Fin (last+1) ↪ Fin m}
    (P : ChartMatch k c L a C last e) (s : Slot) : ∃ u : Slot,
    L (c.basis (numbered u).val)=(numbered s).val ∧
    ((coreScreen (Books.core k)).edge u).map a a=(C.rawEdge last s).map e e := by
  cases h : Books.pairOf s with
  | some z =>
    obtain ⟨t,b⟩ := z
    have pos := (slots s).2 t b h
    refine ⟨rawSlot (P.pairs t) b,?_,?_⟩
    · rw [pos,raw_point,raw_point]
      exact P.points t b
    · rw [raw_edge,Chart.rawEdge,h]
      exact P.edges t b
  | none =>
    obtain rfl := (slots s).1 h
    refine ⟨5,?_,?_⟩
    · calc
        L (c.basis (numbered 5).val) =
            L (c.basis (pointOfNat (dir (P.pairs 0) false).val))+
            L (c.basis (pointOfNat (dir (P.pairs 0) true).val)) := by
              rw [←map_add,←map_add,center]
        _ = (numbered 5).val := by rw [P.points,P.points,center]
    · have one := congrArg Prod.fst (P.edges 0 true)
      have two := congrArg Prod.fst (P.edges 0 false)
      change a (physicalEdge k (P.pairs 0) true).1=e (C.hat last 0) at one
      change a (physicalEdge k (P.pairs 0) false).1=e (C.hat last 1) at two
      rw [(hub_heads k _).1] at one
      rw [(hub_heads k _).2] at two
      exact Prod.ext one two

/-- The two charts use independent numberings of their visible hats.
At every old direction, both ordered endpoints name the same hats
after embedding into the physical game. -/
theorem shared_old_edges {m k l} (c d : Change) (a : Sites k ↪ Fin m) (b : Sites l ↪ Fin m)
    (al : CorePrices.aligned (Books.core k) (Books.core l) c d a b) {C D : Chart} {p q : ℕ}
    (e : Fin (p+1) ↪ Fin m) (f : Fin (q+1) ↪ Fin m) (L R : Four ≃ₗ[Bit] Four) (axis : Fin 3)
    (level : ∀ w,Triangle.decode (normal axis) (L w)=w.2) (old : ∀ u : Three,L (u,0)=R (u,0))
    (P : ChartMatch k c L a C p e) (Q : ChartMatch l d R b D q f) (s : Slot)
    (hs : Triangle.decode (normal axis) (numbered s).val=0) :
    (C.rawEdge p s).map e e=(D.rawEdge q s).map f f := by
  obtain ⟨i,hi,ei⟩ := P.places s
  obtain ⟨j,hj,ej⟩ := Q.places s
  let x := c.basis (numbered i).val
  have hz : x.2=0 := (level x).symm.trans ((congrArg (Triangle.decode (normal axis)) hi).trans hs)
  have here : R x=L x := by
    have same := (old x.1).symm
    rwa [←hz,Prod.eta] at same
  have spot : c.basis (numbered i).val=d.basis (numbered j).val :=
    R.injective (here.trans (hi.trans hj.symm))
  have sig := matched_signs k l c d a b al i j spot hz
  have pair := al i j spot hz
  simp only [sig,bne_self_eq_false,SevenProduct.swapEnds,Bool.false_eq_true,if_false] at pair
  exact ei.symm.trans ((Prod.ext pair.1.symm pair.2.symm).trans ej)

end Levine.BookPair
