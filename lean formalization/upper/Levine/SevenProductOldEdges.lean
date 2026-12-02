import Levine.SevenProductFrames
import Levine.SevenProductVertices

/-! The seven old edges impose concrete equations on every matching of
two seven-hat diagrams. Their orientation is fixed by one reversal and
one character on the common three-dimensional space. -/

namespace Levine.SevenProduct

open Anchor CutSpace FiniteGame QuotientBridge GraphRelabel
open scoped BigOperators Classical

set_option maxRecDepth 8192
set_option maxHeartbeats 1500000

def oldVector (k : Fin 7) := pointOfNat (k.val+1)

theorem oldVector_last : ∀ k : Fin 7,(oldVector k).2=0 := by decide
theorem oldVector_ne : ∀ k : Fin 7,oldVector k ≠ 0 := by decide

def Frame.slot (f : Frame) (k : Fin 7) : Slot :=
  Fin.ofNat 15 ((pointCode (f.map (oldVector k))).val-1)

theorem Frame.slot_spec (f : Frame) (surj : Function.Surjective f.map) (k : Fin 7) :
    (numbered (f.slot k)).val=f.map (oldVector k) := by
  have inj := (Finite.injective_iff_surjective).mpr surj
  have nz : f.map (oldVector k) ≠ 0 := fun h => oldVector_ne k (inj (h.trans (map_zero f.map).symm))
  exact (by decide : ∀ v : Four, v≠0 →
    (numbered (Fin.ofNat 15 ((pointCode v).val-1))).val=v) _ nz

def swapEnds {I : Type*} (b : Bool) (e : I × I) := if b then e.swap else e

theorem common_edges {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y z : Observations n} (A : Chart hn g T y) (B : Chart hn g T z) (k l : Slot)
    (same : A.change.basis (numbered k).val=B.change.basis (numbered l).val)
    (zero : (A.change.basis (numbered k).val).2=0) :
    let (i,j) := swapEnds (A.change.swap (numbered k) != B.change.swap (numbered l)) (SevenHat.edge k)
    B.hats (SevenHat.edge l).1=A.hats i ∧ B.hats (SevenHat.edge l).2=A.hats j := by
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
  change (let t := swapEnds _ (SevenHat.edge k);
    B.hats (SevenHat.edge l).1=A.hats t.1 ∧ B.hats (SevenHat.edge l).2=A.hats t.2)
  cases u : A.change.swap (numbered k) <;> cases v : B.change.swap (numbered l) <;>
    simp only [GraphRelabel.Change.head,u,v,Bool.false_eq_true,if_false,if_true] at a b <;>
    simp only [swapEnds,Bool.bne_false,Bool.bne_true,Bool.not_true,
      Bool.not_false,Bool.false_eq_true,if_false,if_true,Prod.fst_swap,Prod.snd_swap]
  · exact ⟨b.1.symm.trans (H.symm.trans a.1),b.2.symm.trans (J.symm.trans a.2)⟩
  · exact ⟨b.1.symm.trans (J.symm.trans a.2),b.2.symm.trans (H.symm.trans a.1)⟩
  · exact ⟨b.1.symm.trans (H.symm.trans a.2),b.2.symm.trans (J.symm.trans a.1)⟩
  · exact ⟨b.1.symm.trans (J.symm.trans a.1),b.2.symm.trans (H.symm.trans a.2)⟩

def oriented (f h : Frame) (r : Square) (rev : Bool) (R : Overlap) : Prop :=
  ∀ k : Fin 7, let e := swapEnds (rev != SevenHat.oddDot r.val (k.val+1)) (SevenHat.edge (f.slot k))
               let w := SevenHat.edge (h.slot k)
               R w.1=some e.1 ∧ R w.2=some e.2

theorem shift_old (a b : GraphRelabel.Change) (f h : Frame) :
    (encode (shift a b f h)).val<8 := by
  have hz : shift a b f h (0,1)=0 := by
    change (((linear a.offset).comp f.map+(linear b.offset).comp h.map) (oldProject (0,1)))=0
    rw [show oldProject (0,1)=0 by rfl,map_zero]
  have E := Triangle.decode_label (shift a b f h)
  have l := DFunLike.congr_fun E (0,1)
  rw [hz,← encode_eq] at l
  exact (by decide : ∀ k : Code, Triangle.decode k (0,1)=0 → k.val<8) _ l

def oldShift (a b : GraphRelabel.Change) (f h : Frame) : Square :=
  ⟨(encode (shift a b f h)).val, shift_old a b f h⟩

theorem swap_formula (a b : GraphRelabel.Change) (f h : Frame)
    (hf : Function.Surjective f.map) (hh : Function.Surjective h.map) (k : Fin 7) :
    (a.swap (numbered (f.slot k)) != b.swap (numbered (h.slot k))) =
      ((b.reverseAll != a.reverseAll) != SevenHat.oddDot (oldShift a b f h).val (k.val+1)) := by
  have spec : ∀ (r : Code) (k : Fin 7), SevenHat.oddDot r.val (k.val+1)=
      decide (Triangle.decode r (oldVector k)≠0) := by decide
  have lead : oldProject (oldVector k)=oldVector k := by
    change ((oldVector k).1,0)=oldVector k
    exact Prod.ext rfl (oldVector_last k).symm
  simp only [GraphRelabel.Change.swap,member,Frame.slot_spec f hf,Frame.slot_spec h hh,
    oldShift,spec,encode_eq,Triangle.decode_label,shift,LinearMap.comp_apply,lead,LinearMap.add_apply,
    linear_apply]
  exact (by decide : ∀ (r s : Bit) (t u : Bool),
    ((decide (r≠0) != t) != (decide (s≠0) != u)) = ((u != t) != decide (r+s≠0))) _ _ _ _

theorem physical_oriented {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y z : Observations n} (A : Chart hn g T y) (B : Chart hn g T z) (R : Overlap)
    (exactR : Exact R A.hats B.hats) :
    let f := firstFrame A.change
    let h := secondFrame A.change B.change
    oriented f h (oldShift A.change B.change f h) (B.change.reverseAll != A.change.reverseAll) R := by
  let f := firstFrame A.change
  let h := secondFrame A.change B.change
  let hf := preferred_onto (Triangle.oldSlot A.change)
  let hh := second_onto A.change B.change
  change oriented f h _ _ R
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

end Levine.SevenProduct
