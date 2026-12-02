import Levine.BookCommonSigns

/-! In the common directed old graph, a vertex with four outgoing old
arrows is the hub for the second half of a book pair. The old edge between
the hubs is distinguished by the presence of outgoing arrows at its tail. -/

namespace Levine.Books

open Anchor CutSpace GraphRelabel Terminal AnchorDegrees QuotientBridge Finset
open scoped Classical

def outgoing {V I} [Fintype V] [DecidableEq I] (on : V → Bool) (edge : V → I×I) (x : I) : ℕ :=
  (univ.filter fun v => on v && (x==(edge v).1)).card

private theorem out_emb {V I J} [Fintype V] [DecidableEq I] [DecidableEq J]
    (a : I ↪ J) (on : V → Bool) (e : V → I×I) (x : I) :
    outgoing on (fun v => (a (e v).1,a (e v).2)) (a x)=outgoing on e x := by
  simp [outgoing]

private theorem out_transport {V W I} [Fintype V] [Fintype W] [DecidableEq I]
    (p : V ≃ W) (on : V → Bool) (on' : W → Bool) (e : V → I×I) (e' : W → I×I)
    (ho : ∀ v, on v=on' (p v)) (he : ∀ v,on v=true → e v=e' (p v)) (x : I) :
    outgoing on e x=outgoing on' e' x := by
  let A := univ.filter fun v => on v && (x==(e v).1)
  let B := univ.filter fun w => on' w && (x==(e' w).1)
  have eq : A.map p.toEmbedding=B := by
    ext w
    obtain ⟨v,rfl⟩ := p.surjective w
    rw [mem_map_equiv,Equiv.symm_apply_apply]
    change v∈univ.filter _ ↔ p v∈univ.filter _
    simp only [mem_filter,mem_univ,true_and,Bool.and_eq_true,←ho,beq_iff_eq]
    by_cases old : on v=true
    · rw [he v old]
    · simp [old]
  change A.card=B.card
  rw [←eq,card_map]

private def degreeAt (k : Kind) (s : Slot) (x : Fin (OldProfile.coreScreen (core k)).size) : ℕ :=
  outgoing (on s) (OldProfile.coreScreen (core k)).edge x

def secondHalf (v : Slot) : Bool := (v.val+1).testBit 1

set_option maxRecDepth 16384 in
set_option maxHeartbeats 1200000 in
private theorem counts : ∀ (k : Kind) (s v : Slot),on s v=true →
    let e := (OldProfile.coreScreen (core k)).edge v
    (degreeAt k s e.1=4 ↔ secondHalf v=true) ∧ (0<degreeAt k s e.2 ↔ v=5) := by
  decide +kernel

private theorem matched_signs {m} (k l : Kind) (c d : Change)
    (a : Fin (OldProfile.coreScreen (core k)).size ↪ Fin m)
    (b : Fin (OldProfile.coreScreen (core l)).size ↪ Fin m)
    (aligned : CorePrices.aligned (core k) (core l) c d a b) (v w : Slot)
    (same : c.basis (numbered v).val=d.basis (numbered w).val)
    (old : (c.basis (numbered v).val).2=0) :
    c.swap (numbered v)=d.swap (numbered w) := by
  let L := LinearEquiv.refl Bit Four
  have height : ∀ u : Four,Triangle.decode 8 u=u.2 := by decide +kernel
  obtain ⟨rev,offset⟩ := BookPair.common_book_signs k l c d a b aligned 8 L L height (fun _ => rfl)
  let u := c.basis (numbered v).val
  have h₀ : Triangle.decode 8 u=0 := (height u).trans old
  have eq := offset ⟨u,h₀⟩
  change linear c.offset (c.basis.symm u)=linear d.offset (d.basis.symm u) at eq
  change linear c.offset (c.basis.symm (c.basis (numbered v).val))=
    linear d.offset (d.basis.symm (c.basis (numbered v).val)) at eq
  rw [c.basis.symm_apply_apply,same,d.basis.symm_apply_apply] at eq
  simp only [Change.swap,member,←linear_apply,eq,rev]

/-- A matched old slot is central in one chart exactly when it is central
in the other, and lies on the same side of the two-hub model in both. -/
theorem old_coordinates {m} (k l : Kind) (c d : Change)
    (a : Fin (OldProfile.coreScreen (core k)).size ↪ Fin m)
    (b : Fin (OldProfile.coreScreen (core l)).size ↪ Fin m)
    (aligned : CorePrices.aligned (core k) (core l) c d a b) (u v : Slot)
    (same : c.basis (numbered u).val=d.basis (numbered v).val)
    (old : (c.basis (numbered u).val).2=0) :
    (u=5 ↔ v=5) ∧ secondHalf u=secondHalf v := by
  let p := (Collision.point c).trans (Collision.point d).symm
  let edgeL := (OldProfile.coreScreen (core k)).edge
  let edgeR := (OldProfile.coreScreen (core l)).edge
  let A := fun w => (a (edgeL w).1,a (edgeL w).2)
  let B := fun w => (b (edgeR w).1,b (edgeR w).2)
  have location w : c.basis (numbered w).val=d.basis (numbered (p w)).val :=
    (congrArg Subtype.val ((Collision.point d).apply_symm_apply (Collision.point c w))).symm
  have index : p u=v := (Collision.point d).injective (Subtype.ext ((location u).symm.trans same))
  have on_eq w : on (Triangle.oldSlot c) w=on (Triangle.oldSlot d) (p w) := by
    apply Bool.eq_iff_iff.mpr
    simp only [on,Bool.not_eq_true',Triangle.oldSlot_old,location w]
  have directed w (hw : on (Triangle.oldSlot c) w=true) : A w=B (p w) := by
    have h := (Triangle.oldSlot_old c w).mp (by simpa only [on,Bool.not_eq_true'] using hw)
    have sign := matched_signs k l c d a b aligned w (p w) (location w) h
    have e := aligned w (p w) (location w) h
    simp only [sign,bne_self_eq_false,SevenProduct.swapEnds,Bool.false_eq_true,if_false] at e
    exact Prod.ext e.1.symm e.2.symm
  have ou : on (Triangle.oldSlot c) u=true := by
    simpa only [on,Bool.not_eq_true'] using (Triangle.oldSlot_old c u).mpr old
  have ov := (on_eq u).symm.trans ou
  rw [index] at ov
  have edges := directed u ou
  rw [index] at edges
  have transfer (i j) (place : a i=b j) : degreeAt k (Triangle.oldSlot c) i=degreeAt l (Triangle.oldSlot d) j := by
    unfold degreeAt
    rw [←out_emb a,←out_emb b]
    exact (out_transport p _ _ A B on_eq directed (a i)).trans (congrArg (outgoing _ B) place)
  have left := transfer _ _ (congrArg Prod.fst edges)
  have right := transfer _ _ (congrArg Prod.snd edges)
  obtain ⟨sh,ch⟩ := counts k _ _ ou
  obtain ⟨sh',ch'⟩ := counts l _ _ ov
  constructor
  · rw [←ch,←ch',right]
  · apply Bool.eq_iff_iff.mpr
    rw [←sh,←sh',left]

end Levine.Books
