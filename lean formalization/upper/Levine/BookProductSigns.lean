import Levine.BookPrototypes
import Levine.SevenProductAligned

/-! The book product character in equation (RH3). For any two lifts
of the exterior direction, their sum translates the complete old
hyperplane. The other sign records whether the two full frequencies
are different. -/

namespace Levine.Books.Signs

open Anchor CutSpace SevenProduct
open scoped Classical

abbrev Label := Product.Label
abbrev Plane (a : Label) := LinearMap.ker a

def CommonOld (a r s : Label) : Prop := ∀ v : Plane a,r v.val=s v.val

private theorem determines (a r s : Label) (common : CommonOld a r s) (e : Four)
    (outside : a e=1) (last : r e=s e) : r=s := by
  apply LinearMap.ext
  intro x
  rcases (by decide : ∀ b : Bit,b=0 ∨ b=1) (a x) with hz|ho
  · exact common ⟨x,hz⟩
  · have h : a (x+e)=0 := by rw [map_add,ho,outside];decide
    have eq := common ⟨x+e,h⟩
    change r (x+e)=s (x+e) at eq
    rw [map_add,map_add,last] at eq
    exact add_right_cancel eq

/-- The two lifts of each old frequency differ by the normal. -/
theorem fiber (a r s : Label) (common : CommonOld a r s) (e : Four) (outside : a e=1) :
    r=s ∨ s=r+a := by
  by_cases h : r e=s e
  · exact Or.inl (determines a r s common e outside h)
  · apply Or.inr
    refine determines a s (r+a) ?_ e outside ?_
    · intro v
      simp only [LinearMap.add_apply,show a v.val=0 from v.property,add_zero,(common v).symm]
    · rw [LinearMap.add_apply,outside]
      exact (by decide : ∀ x y : Bit,x≠y → y=x+1) _ _ h

noncomputable def zeta (r s : Label) (v : Four) : ℤ :=
  hatCharacter (r v) * (if r=s then 1 else -1)

def translate (a : Label) (e f : Four) (he : a e=1) (hf : a f=1) : Plane a ≃ Plane a :=
  Equiv.addRight (⟨e+f,by change a (e+f)=0;rw [map_add,he,hf];decide⟩ : Plane a)

/-- The translation is independent of the frequency, hence the same
permutation of slots works for every physical input. -/
theorem translate_val (a : Label) (e f : Four) (he : a e=1) (hf : a f=1) (v : Plane a) :
    (translate a e f he hf v).val = v.val+(e+f) := rfl

/-- The canonical sign formula for arbitrary representatives of the
nonzero coset and arbitrary compatible full frequencies. -/
theorem rh3 (a r s : Label) (common : CommonOld a r s) (e f : Four)
    (he : a e=1) (hf : a f=1) (v : Plane a) :
    hatCharacter (r (v.val+e)+s f) = zeta r s (translate a e f he hf v).val := by
  have sum : r (v.val+e)+s f=r (v.val+(e+f))+(r f+s f) := by
    simp only [map_add]
    exact (by decide : ∀ x y z t : Bit,(x+y)+t=(x+(y+z))+(z+t)) _ _ _ _
  rw [sum,hatCharacter_add,zeta,translate_val]
  congr 1
  by_cases eq : r=s
  · subst s
    simpa only [if_true] using (by decide : ∀ x : Bit,hatCharacter (x+x)=1) (r f)
  · rw [if_neg eq]
    rcases fiber a r s common f hf with h|h
    · exact (eq h).elim
    · rw [h,LinearMap.add_apply,hf]
      exact (by decide : ∀ x : Bit,hatCharacter (x+(x+1))=-1) _

/-- The eight physical slots in the coordinates of any book frame. -/
def oldEquiv (a : Label) (L : Four ≃ₗ[Bit] Four) (level : ∀ w,a (L w)=w.2) : Three ≃ Plane a where
  toFun t := ⟨L (t,0),level (t,0)⟩
  invFun v := (L.symm v.val).1
  left_inv t := by simp
  right_inv v := by
    have last : (L.symm v.val).2=0 := by rw [←level (L.symm v.val),L.apply_symm_apply];exact v.property
    apply Subtype.ext
    change L ((L.symm v.val).1,0)=v.val
    rw [←last,Prod.mk.eta,L.apply_symm_apply]

def slots (a : Label) (L : Four ≃ₗ[Bit] Four) (level : ∀ w,a (L w)=w.2)
    (e f : Four) (he : a e=1) (hf : a f=1) : Square ≃ Plane a :=
  AnchorPrice.threeEquiv.trans ((oldEquiv a L level).trans (translate a e f he hf))

def read (L : Four ≃ₗ[Bit] Four) (offset phys : Label) : Label := phys.comp L.symm.toLinearMap+offset

theorem read_at (L : Four ≃ₗ[Bit] Four) (offset phys : Label) (v : Four) :
    read L offset phys (L v)=phys v+offset (L v) := by simp [read]

theorem readings_common (a : Label) (L R : Four ≃ₗ[Bit] Four) (level : ∀ w,a (L w)=w.2)
    (old : ∀ u : Three,L (u,0)=R (u,0)) (p q : Label) (offsets : CommonOld a p q)
    (r s : Label) (fixed : Product.Compatible r s) : CommonOld a (read L p r) (read R q s) := by
  intro v
  let u := (oldEquiv a L level).symm v
  have hu : L (u,0)=v.val := congrArg Subtype.val ((oldEquiv a L level).apply_symm_apply v)
  have hv : R (u,0)=v.val := (old u).symm.trans hu
  calc
    read L p r v.val = r (u,0)+p v.val := by conv_lhs => rw [←hu,read_at];rw [hu]
    _ = s (u,0)+q v.val := by rw [fixed,offsets v]
    _ = read R q s v.val := by conv_rhs => rw [←hv,read_at];rw [hv]

/-- Both frames may choose their own exterior lift. This exhibits the
same permutation and the same orientation correction for all labels. -/
theorem physical_rh3 (a : Label) (L R : Four ≃ₗ[Bit] Four) (level : ∀ w,a (L w)=w.2)
    (old : ∀ u : Three,L (u,0)=R (u,0)) (outside : a (R (0,1))=1)
    (p q : Label) (offsets : CommonOld a p q) (r s : Label) (fixed : Product.Compatible r s)
    (u : Square) : let e:=L (0,1); let f:=R (0,1); let t:=AnchorPrice.threeEquiv u
    Product.productSign r s t = hatCharacter (p (L (t,1))+q f) *
      zeta (read L p r) (read R q s) ((slots a L level e f (level (0,1)) outside) u).val := by
  dsimp only
  let t := AnchorPrice.threeEquiv u
  let v := oldEquiv a L level t
  have eq := rh3 a (read L p r) (read R q s) (readings_common a L R level old p q offsets r s fixed)
    (L (0,1)) (R (0,1)) (level (0,1)) outside v
  change _ = _ * zeta (read L p r) (read R q s)
    (translate a (L (0,1)) (R (0,1)) (level (0,1)) outside v).val
  rw [←eq]
  have add : v.val+L (0,1)=L (t,1) := by
    change L (t,0)+L (0,1)=_
    rw [←map_add]
    congr 1
    simp
  rw [add,read_at,read_at]
  change hatCharacter (r (t,1)+s (0,1))=_
  exact (by decide : ∀ a b c d : Bit,hatCharacter (a+b)=hatCharacter (c+d)*hatCharacter ((a+c)+(b+d))) _ _ _ _

end Levine.Books.Signs
