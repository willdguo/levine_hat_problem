import Levine.MixedVertices
import Levine.SevenProductOldEdges

/-! A shared physical anchor forces agreement on all seven old directed
edges, for any of the ten possible second graphs. -/

namespace Levine.Mixed

open Anchor CutSpace FiniteGame QuotientBridge GraphRelabel Terminal OldProfile
open SevenProduct (Frame swapEnds oldVector oldVector_last firstFrame secondFrame oldShift
  preferred_onto second_onto common_embedding first_coordinate swap_formula Square)
open scoped BigOperators Classical

set_option maxHeartbeats 1500000
set_option maxRecDepth 8192

theorem common_edges {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y z : Observations n} {c : Fin 10} (A : CorePrices.Chart hn g T y 0) (B : CorePrices.Chart hn g T z c) (k l : Slot)
    (same : A.change.basis (numbered k).val=B.change.basis (numbered l).val)
    (zero : (A.change.basis (numbered k).val).2=0) :
    let (i,j) := swapEnds (A.change.swap (numbered k) != B.change.swap (numbered l)) ((coreScreen 0).edge k)
    B.hats ((coreScreen c).edge l).1=A.hats i ∧ B.hats ((coreScreen c).edge l).2=A.hats j := by
  let p := QuotientSymmetry.points A.change.basis (numbered k)
  let q := QuotientSymmetry.points B.change.basis (numbered l)
  have eql : p=q := Subtype.ext same
  have val₂ : p.val.2=0 := zero
  have observation : (extend T y) p.val=(extend T z) q.val := by
    rw [← eql]
    simp [extend,val₂]
  have H := congrArg (fun a => (OrderedChart.atWord hn g a).1) observation
  have J := congrArg (fun a => (OrderedChart.atWord hn g a).2) observation
  change OrderedChart.head hn g (extend T y) p=OrderedChart.head hn g (extend T z) q at H
  change OrderedChart.tail hn g (extend T y) p=OrderedChart.tail hn g (extend T z) q at J
  have a := A.placed k
  have b := B.placed l
  change (let t := swapEnds _ ((coreScreen 0).edge k);
    B.hats ((coreScreen c).edge l).1=A.hats t.1 ∧ B.hats ((coreScreen c).edge l).2=A.hats t.2)
  cases u : A.change.swap (numbered k) <;> cases v : B.change.swap (numbered l) <;>
    simp only [GraphRelabel.Change.head,u,v,Bool.false_eq_true,if_false,if_true] at a b <;>
    simp only [swapEnds,Bool.bne_false,Bool.bne_true,Bool.not_true,
      Bool.not_false,Bool.false_eq_true,if_false,if_true,Prod.fst_swap,Prod.snd_swap]
  · exact ⟨b.1.symm.trans (H.symm.trans a.1),b.2.symm.trans (J.symm.trans a.2)⟩
  · exact ⟨b.1.symm.trans (J.symm.trans a.2),b.2.symm.trans (H.symm.trans a.1)⟩
  · exact ⟨b.1.symm.trans (H.symm.trans a.2),b.2.symm.trans (J.symm.trans a.1)⟩
  · exact ⟨b.1.symm.trans (J.symm.trans a.1),b.2.symm.trans (H.symm.trans a.2)⟩

def oriented (c : Fin 10) (f h : Frame) (r : Square) (rev : Bool) (R : Overlap (coreScreen c).size) : Prop :=
  ∀ k : Fin 7, let e := swapEnds (rev != SevenHat.oddDot r.val (k.val+1)) ((coreScreen 0).edge (f.slot k))
               let w := (coreScreen c).edge (h.slot k)
               R w.1=some e.1 ∧ R w.2=some e.2

theorem physical_oriented {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y z : Observations n} {c : Fin 10} (A : CorePrices.Chart hn g T y 0) (B : CorePrices.Chart hn g T z c) (R : Overlap (coreScreen c).size)
    (exactR : Exact R A.hats B.hats) :
    let f := firstFrame A.change
    let h := secondFrame A.change B.change
    oriented c f h (oldShift A.change B.change f h) (B.change.reverseAll != A.change.reverseAll) R := by
  let f := firstFrame A.change
  let h := secondFrame A.change B.change
  let hf := preferred_onto (Triangle.oldSlot A.change)
  let hh := second_onto A.change B.change
  change oriented c f h _ _ R
  intro k
  have hpt : oldVector k=((oldVector k).1,0) := Prod.ext rfl (oldVector_last k)
  have eq : A.change.basis (numbered (f.slot k)).val=B.change.basis (numbered (h.slot k)).val := by
    rw [f.slot_spec hf,h.slot_spec hh,hpt]
    apply common_embedding
  have hz : (A.change.basis (numbered (f.slot k)).val).2=0 := by
    rw [f.slot_spec hf,first_coordinate,oldVector_last]
  have K := common_edges A B (f.slot k) (h.slot k) eq hz
  rw [swap_formula A.change B.change f h hf hh] at K
  exact ⟨(exactR _ _).mpr K.1,(exactR _ _).mpr K.2⟩

end Levine.Mixed
