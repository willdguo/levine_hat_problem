import Levine.BookProductSigns
import Levine.SevenProductFrameRead

/-! The sixteen integer frequencies and eight integer slots used by the
book prices. The formulas below evaluate the frequencies chosen by the
original physical strategy after the two chart coordinate changes. -/

namespace Levine.Books.Signs

open Anchor CutSpace FiniteGame QuotientBridge SevenProduct
open scoped Classical

open private preferred_coordinate from Levine.SevenProductFrames

/-- The zero-based table index denotes a nonzero four-bit normal. -/
def normalCode (k : Fin 15) : Code := ⟨k.val+1,by omega⟩

abbrev BookSlot (a : Code) := {v : Code // SevenHat.oddDot a.val v.val=false}

private theorem even_iff : ∀ a v : Code,SevenHat.oddDot a.val v.val=false ↔
    Triangle.decode a (pointOfNat v.val)=0 := by decide +kernel

private theorem code_point : ∀ v : Code,pointCode (pointOfNat v.val)=v := by decide +kernel

def slotCode (a : Code) : Plane (Triangle.decode a) ≃ BookSlot a where
  toFun v := ⟨pointCode v.val,(even_iff _ _).mpr (by rw [pointCode_spec];exact v.property)⟩
  invFun v := ⟨pointOfNat v.val.val,(even_iff _ _).mp v.property⟩
  left_inv v := Subtype.ext (pointCode_spec _)
  right_inv v := Subtype.ext (code_point _)

def codeSign (r s v : Code) : ℤ :=
  (if SevenHat.oddDot r.val v.val then -1 else 1)*(if r=s then 1 else -1)

private theorem code_character : ∀ r v : Code,hatCharacter (Triangle.decode r (pointOfNat v.val)) =
    if SevenHat.oddDot r.val v.val then -1 else 1 := by decide +kernel

theorem zeta_code (r s v : Code) : zeta (Triangle.decode r) (Triangle.decode s) (pointOfNat v.val)=codeSign r s v := by
  rw [zeta,codeSign,code_character,Triangle.decode_injective.eq_iff]
  by_cases h : r=s <;> simp [h]

theorem code_fiber (a r s : Code) (common : CommonOld (Triangle.decode a) (Triangle.decode r) (Triangle.decode s))
    (e : Four) (he : Triangle.decode a e=1) : r=s ∨ s=xor r a := by
  rcases fiber _ _ _ common e he with h|h
  · exact Or.inl (Triangle.decode_injective h)
  · exact Or.inr (by simpa only [encode_decode,encode_add_code] using congrArg SevenProduct.encode h)

/-- Choosing either representative of an old frequency gives exactly the
same eight old characters. The sign of a pair still records its equality. -/
def representative (a r : Code) : Code := min r (xor r a)

theorem representative_sign (a r s : Code) (v : BookSlot a) :
    codeSign r s v.val = (if SevenHat.oddDot (representative a r).val v.val.val then (-1:ℤ) else 1)*
      (if r=s then 1 else -1) := by
  have equal : Triangle.decode (xor r a) (pointOfNat v.val.val)=Triangle.decode r (pointOfNat v.val.val) := by
    rw [←encode_add_code,encode_eq,Triangle.decode_label,LinearMap.add_apply,(even_iff _ _).mp v.property,add_zero]
  unfold representative codeSign
  rw [←code_character,←code_character]
  rcases le_total r (xor r a) with h|h
  · rw [min_eq_left h]
  · rw [min_eq_right h,equal]

/-- The book price table takes the smaller of the two actual joint
losses separately in the equal-label and unequal-label columns. -/
def priceLoss (a u : Code) (opposite : Bool) (p q : Code → ℤ) : ℤ :=
  let t := xor u a
  if opposite then min (p u+q t) (p t+q u) else min (p u+q u) (p t+q t)

theorem priceLoss_le (a r s : Code) (fiber : r=s ∨ s=xor r a) (p q : Code → ℤ) :
    priceLoss a (representative a r) (decide (r≠s)) p q ≤ p r+q s := by
  have cancel : ∀ u a : Code,xor (xor u a) a=u := by decide +kernel
  by_cases same : r=s
  · subst s
    rw [show decide (r≠r)=false by simp]
    simp only [priceLoss,Bool.false_eq_true,if_false]
    rcases le_total r (xor r a) with h|h
    · simp only [representative,min_eq_left h]
      exact min_le_left _ _
    · simp only [representative,min_eq_right h,cancel]
      exact min_le_right _ _
  · have eq := fiber.resolve_left same
    rw [show decide (r≠s)=true from decide_eq_true same]
    simp only [priceLoss,if_true,eq]
    rcases le_total r (xor r a) with h|h
    · simp only [representative,min_eq_left h]
      exact min_le_left _ _
    · simp only [representative,min_eq_right h,cancel]
      exact min_le_right _ _

noncomputable def baseFrame (k : Fin 15) : Four ≃ₗ[Bit] Four :=
  LinearEquiv.ofBijective (preferred k).map (Finite.surjective_iff_bijective.mp (preferred_onto k))

private theorem base_level (k : Fin 15) (x : Four) : Triangle.decode (normalCode k) (baseFrame k x)=x.2 :=
  preferred_coordinate k x

/-- Change just the last column while fixing all three old generators. -/
def shear (u : Three) : Four ≃ₗ[Bit] Four :=
  (LinearEquiv.prodComm Bit Three Bit).trans (((LinearEquiv.refl Bit Bit).skewProd (LinearEquiv.refl Bit Three)
    ((LinearMap.id : Bit →ₗ[Bit] Bit).smulRight u)).trans (LinearEquiv.prodComm Bit Bit Three))

private theorem shear_apply (u : Three) (x : Four) : shear u x=(x.1+x.2 • u,x.2) := rfl

noncomputable def liftFrame (k : Fin 15) (e : Four) : Four ≃ₗ[Bit] Four :=
  (shear ((baseFrame k).symm e).1).trans (baseFrame k)

theorem level (k : Fin 15) (e x : Four) : Triangle.decode (normalCode k) (liftFrame k e x)=x.2 := by
  change Triangle.decode _ (baseFrame k (shear _ x))=_
  rw [base_level,shear_apply]

theorem common_old (k : Fin 15) (e f : Four) (u : Three) :
    liftFrame k e (u,0)=liftFrame k f (u,0) := by simp [liftFrame,shear_apply]

theorem last_lift (k : Fin 15) (e : Four) (he : Triangle.decode (normalCode k) e=1) :
    liftFrame k e (0,1)=e := by
  have last : ((baseFrame k).symm e).2=1 := by rw [←base_level k,LinearEquiv.apply_symm_apply,he]
  change baseFrame k (shear _ (0,1))=e
  rw [shear_apply]
  simp only [zero_add,one_smul]
  rw [←last,Prod.mk.eta,LinearEquiv.apply_symm_apply]

/-- Convert a label read in a physical chart to the common book frame. -/
noncomputable def normalized (c : GraphRelabel.Change) (L : Four ≃ₗ[Bit] Four) (p : Label) (raw : Code) : Code :=
  SevenPhysical.label (read L p (Triangle.undoLabel c raw))

/-- This is the integer frequency actually supplied to the physical
book score in `CorePrices.Chart.row`. -/
theorem actualCode_eq_read {n : ℕ} (c : GraphRelabel.Change) (S : Four →ₗ[Bit] Observations n)
    (g : Strategy n) (x : Word n) : Triangle.actualCode c S g x=
      (Gauge.ofChange c).read (SevenPhysical.label (selectedLabel S (g x))) := by
  have twice : c.word (c.word x)=x := by cases h : c.reverseAll <;> simp [GraphRelabel.Change.word,h]
  simp only [Triangle.actualCode,GraphRelabel.Change.selector,twice,Gauge.ofChange,Triangle.decode_label,encode_eq]

theorem normalized_actual {n : ℕ} (c : GraphRelabel.Change) (L : Four ≃ₗ[Bit] Four) (p : Label)
    (S : Four →ₗ[Bit] Observations n) (g : Strategy n) (x : Word n) :
    Triangle.decode (normalized c L p (Triangle.actualCode c S g x))=read L p (selectedLabel S (g x)) := by
  rw [normalized,Triangle.decode_label,Triangle.actualCode_undo]

/-- The eight integer slots used in the product certificate, in the
order induced by the two specified exterior lifts. -/
noncomputable def priceSlots (k : Fin 15) (e f : Four) (he : Triangle.decode (normalCode k) e=1)
    (hf : Triangle.decode (normalCode k) f=1) : Square ≃ BookSlot (normalCode k) :=
  (slots _ (liftFrame k e) (level k e) e f he hf).trans (slotCode _)

theorem priceSlots_value (k : Fin 15) (e f : Four) (he : Triangle.decode (normalCode k) e=1)
    (hf : Triangle.decode (normalCode k) f=1) (u : Square) :
    pointOfNat ((priceSlots k e f he hf u).val.val)=
      liftFrame k e (AnchorPrice.threeEquiv u,0)+(e+f) := pointCode_spec _

end Levine.Books.Signs
