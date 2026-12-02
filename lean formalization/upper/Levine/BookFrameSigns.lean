import Levine.BookPriceSigns

/-! Book product signs when the physical old coordinates undergo any
common invertible change of basis. Neither frame's old columns are
prescribed in advance. -/

namespace Levine.Books.Signs

open Anchor CutSpace SevenProduct QuotientBridge
open scoped Classical

open private undo_gauge from Levine.BookPriceSigns

/-- The second exterior generator is outside as soon as both frames
identify precisely the same embedded old three-space. -/
theorem outside_right (a : Label) (L R : Four ≃ₗ[Bit] Four) (level : ∀ w,a (L w)=w.2)
    (old : ∀ u : Three,L (u,0)=R (u,0)) : a (R (0,1))=1 := by
  rcases (by decide : ∀ b : Bit,b=0 ∨ b=1) (a (R (0,1))) with h|h
  · let v : Plane a := ⟨R (0,1),h⟩
    let u := (oldEquiv a L level).symm v
    have hu : L (u,0)=R (0,1) := congrArg Subtype.val ((oldEquiv a L level).apply_symm_apply v)
    have contradiction := congrArg Prod.snd (R.injective ((old u).symm.trans hu))
    exact (zero_ne_one contradiction).elim
  · exact h

def frameBit (L R : Four ≃ₗ[Bit] Four) (p q : Label) (u : Square) : Bit :=
  p (L (AnchorPrice.threeEquiv u,1))+q (R (0,1))

noncomputable def frameSlots (a : Code) (L R : Four ≃ₗ[Bit] Four)
    (level : ∀ w,Triangle.decode a (L w)=w.2) (old : ∀ u : Three,L (u,0)=R (u,0)) : Square ≃ BookSlot a :=
  (slots (Triangle.decode a) L level (L (0,1)) (R (0,1)) (level (0,1)) (outside_right _ L R level old)).trans (slotCode a)

theorem frameSlot_value (a : Code) (L R : Four ≃ₗ[Bit] Four)
    (level : ∀ w,Triangle.decode a (L w)=w.2) (old : ∀ u : Three,L (u,0)=R (u,0)) (u : Square) :
    pointOfNat (frameSlots a L R level old u).val.val = L (AnchorPrice.threeEquiv u,0)+(L (0,1)+R (0,1)) :=
  pointCode_spec _

/-- The 32 physical states have the canonical signs for wholly arbitrary
common old coordinates. The translation and its orientation depend only
on the two frames and their fixed offsets. -/
theorem state_in_frames (c d : GraphRelabel.Change) (a : Code) (L R : Four ≃ₗ[Bit] Four)
    (level : ∀ w,Triangle.decode a (L w)=w.2) (old : ∀ u : Three,L (u,0)=R (u,0)) (p q : Label)
    (offsets : CommonOld (Triangle.decode a) p q) (i : State) :
    let l := normalized c L p ((Gauge.ofChange c).read (first i))
    let j := normalized d R q ((Gauge.ofChange d).read (second i))
    (l=j ∨ j=xor l a) ∧ ∀ u : Square,phase u i=hatCharacter (frameBit L R p q u)*
      codeSign l j (frameSlots a L R level old u).val := by
  dsimp only
  simp only [normalized,undo_gauge,phase_eq]
  let r := Triangle.decode (first i)
  let s := Triangle.decode (second i)
  have same : Product.Compatible r s := (by decide : ∀ i : State,∀ u : Three,
    Triangle.decode (first i) (u,0)=Triangle.decode (second i) (u,0)) i
  have co := readings_common (Triangle.decode a) L R level old p q offsets r s same
  constructor
  · apply code_fiber a _ _ _ (L (0,1)) (level (0,1))
    simpa only [Triangle.decode_label] using co
  · intro u
    have h := physical_rh3 (Triangle.decode a) L R level old (outside_right _ L R level old)
      p q offsets r s same u
    rw [←zeta_code,Triangle.decode_label,Triangle.decode_label,frameSlot_value]
    exact h

end Levine.Books.Signs
