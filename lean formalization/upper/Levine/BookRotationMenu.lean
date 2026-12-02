import Levine.BookOrbitChecks
import Levine.BookSingleCharts

namespace Levine.BookPair

open Anchor

namespace RotationCode

def number (r : RotationCode) : Fin 512 := ⟨r.a.val+8*r.b.val+64*r.c.val,by omega⟩

def decode (i : Fin 512) : RotationCode :=
  ⟨Fin.ofNat 8 i.val,Fin.ofNat 8 (i.val/8),Fin.ofNat 8 (i.val/64)⟩

theorem decode_number (r : RotationCode) : decode r.number=r := by
  obtain ⟨a,b,c⟩ := r
  exact (by decide +kernel : ∀ a b c : Fin 8,decode (number ⟨a,b,c⟩)=⟨a,b,c⟩) a b c

def thenCode (r s : RotationCode) : RotationCode := ⟨s.act r.a,s.act r.b,s.act r.c⟩

theorem compose_code (P : Three ≃ₗ[Bit] Three) (s : RotationCode) (hs : s.Valid) :
    ofEquiv (P.trans (s.equiv hs))=(ofEquiv P).thenCode s := by
  have col (v : Fin 8) : AnchorPrice.threeEquiv.symm (s.equiv hs (P (AnchorPrice.threeEquiv v)))=
      s.act (AnchorPrice.threeEquiv.symm (P (AnchorPrice.threeEquiv v))) := by
    apply AnchorPrice.threeEquiv.injective
    rw [Equiv.apply_symm_apply,s.read,Equiv.apply_symm_apply]
    rfl
  change RotationCode.mk _ _ _=RotationCode.mk _ _ _
  simp only [RotationCode.mk.injEq]
  exact ⟨col 1,col 2,col 4⟩

end RotationCode

theorem rotate_trans (P Q : Three ≃ₗ[Bit] Three) :
    Books.rotatePairs (P.trans Q)=(Books.rotatePairs P).trans (Books.rotatePairs Q) := by
  apply LinearEquiv.ext
  intro x
  apply Books.pairView.injective
  simp only [Books.rotatePairs,LinearEquiv.trans_apply,LinearEquiv.apply_symm_apply,
    LinearEquiv.prodCongr_apply,LinearEquiv.refl_apply]

structure Template where
  last : ℕ
  chart : Chart
  kind : Books.Kind
  first : Bool
  deriving DecidableEq, Repr

structure MenuEntry where
  template : Fin 155
  labels : ℕ
  shift : RotationCode
  deriving DecidableEq, Repr

def SingleMenu := Fin 3 → Books.Kind → RotationCode → MenuEntry
def TemplateList := Fin 3 → Fin 155 → Template

def SingleMenu.layout (T : TemplateList) (row : MenuEntry) (a : Fin 3) : SingleChart :=
  ⟨(T a row.template).last,(T a row.template).chart,row.labels⟩

def SingleMenu.check (M : SingleMenu) (T : TemplateList) (a : Fin 3) (k : Books.Kind) (r : RotationCode) : Bool :=
  if r.Valid then
    let row := M a k r
    let s := row.shift
    let next := M a k (r.thenCode s)
    ((T a row.template).kind==k) && (SingleMenu.layout T row a).test k r &&
      decide s.Valid && RotationCode.frameTest a a s s && (T a next.template).first
  else true

def SingleMenu.Valid (M : SingleMenu) (T : TemplateList) : Prop :=
  ∀ a k r,M.check T a k r=true

/-- Choose a common rotation in the stabilizer of the old hyperplane
so the first book occurs among the retained first templates. The second
book is allowed to use any template of its physical kind. -/
theorem SingleMenu.presents (M : SingleMenu) (T : TemplateList) (tests : M.Valid T) {m}
    (k l : Books.Kind) (c d : GraphRelabel.Change) (a : Sites k ↪ Fin m) (b : Sites l ↪ Fin m)
    (al : CorePrices.aligned (Books.core k) (Books.core l) c d a b) :
    ∃ axis i j, (T axis i).kind=k ∧ (T axis j).kind=l ∧ (T axis i).first=true ∧
      ∃ L R : Four ≃ₗ[Bit] Four, ∃ e : Fin ((T axis i).last+1) ↪ Fin m,
      ∃ f : Fin ((T axis j).last+1) ↪ Fin m,
      (∀ w,Triangle.decode (normal axis) (L w)=w.2) ∧ (∀ u : Three,L (u,0)=R (u,0)) ∧
      Nonempty (ChartMatch k c L a (T axis i).chart (T axis i).last e) ∧
      Nonempty (ChartMatch l d R b (T axis j).chart (T axis j).last f) := by
  obtain ⟨axis,P,Q,h,old⟩ := Books.normalized_frames k l c d a b al
  have atCode (n : Books.Kind) (r : RotationCode) (hr : r.Valid) := tests axis n r
  simp only [SingleMenu.check] at atCode
  let S := (M axis k (RotationCode.ofEquiv P)).shift
  have firstTest := atCode k (RotationCode.ofEquiv P) (RotationCode.ofEquiv_valid P)
  simp only [RotationCode.ofEquiv_valid,if_true,Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq] at firstTest
  have vs : S.Valid := firstTest.1.1.2
  let E := S.equiv vs
  let U := P.trans E
  let V := Q.trans E
  let i := (M axis k (RotationCode.ofEquiv U)).template
  let j := (M axis l (RotationCode.ofEquiv V)).template
  have first : (T axis i).first=true := by
    change (T axis (M axis k (RotationCode.ofEquiv (P.trans (S.equiv vs)))).template).first=true
    rw [RotationCode.compose_code]
    exact firstTest.2
  have entry (n : Books.Kind) (A : Three ≃ₗ[Bit] Three) :
      (T axis (M axis n (RotationCode.ofEquiv A)).template).kind=n ∧
      (SingleMenu.layout T (M axis n (RotationCode.ofEquiv A)) axis).test n (RotationCode.ofEquiv A)=true := by
    have good := atCode n (RotationCode.ofEquiv A) (RotationCode.ofEquiv_valid A)
    simp only [RotationCode.ofEquiv_valid,if_true,Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq] at good
    exact good.1.1.1
  have haveP := entry k U
  have haveQ := entry l V
  let A := SingleMenu.layout T (M axis k (RotationCode.ofEquiv U)) axis
  let B := SingleMenu.layout T (M axis l (RotationCode.ofEquiv V)) axis
  let e := (Function.Embedding.mk (A.hat k) (A.injective haveP.2)).trans a
  let f := (Function.Embedding.mk (B.hat l) (B.injective haveQ.2)).trans b
  let L := c.basis.symm.trans (Books.rotatePairs U)
  let R := d.basis.symm.trans (Books.rotatePairs V)
  refine ⟨axis,i,j,haveP.1,haveQ.1,first,L,R,e,f,?_,?_,?_,?_⟩
  · intro w
    have height := (RotationCode.frame_of_test vs vs firstTest.1.2).1
    have same := height (Books.rotatePairs E ((Books.rotatePairs P) (c.basis.symm w)))
    change Triangle.decode (normal axis) ((Books.rotatePairs E).symm
      (Books.rotatePairs E ((Books.rotatePairs P) (c.basis.symm w))))=_ at same
    simp only [LinearEquiv.symm_apply_apply] at same
    simpa only [L,U,rotate_trans,LinearEquiv.trans_apply] using same.symm.trans (h w)
  · intro u
    simpa only [L,R,U,V,rotate_trans,LinearEquiv.trans_apply] using congrArg (Books.rotatePairs E) (old u)
  · have fact := A.places (RotationCode.ofEquiv_valid U) haveP.2 a c
    rw [RotationCode.ofEquiv_equiv] at fact
    exact ⟨fact⟩
  · have fact := B.places (RotationCode.ofEquiv_valid V) haveQ.2 b d
    rw [RotationCode.ofEquiv_equiv] at fact
    exact ⟨fact⟩

end Levine.BookPair
