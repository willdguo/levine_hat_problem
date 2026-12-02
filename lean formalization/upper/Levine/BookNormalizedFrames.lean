import Levine.BookPairFrames

/-! Both book coordinate systems can use one of the three actual search
normals. In each book this changes only the index of the seven pairs and
preserves the two halves of every pair. -/

namespace Levine.Books

open Anchor CutSpace GraphRelabel QuotientBridge
open SevenProduct (Code pointCode pointCode_spec)
open scoped Classical

def rotatePairs (U : Three ≃ₗ[Bit] Three) : Four ≃ₗ[Bit] Four :=
  pairView.trans ((U.prodCongr (LinearEquiv.refl Bit Bit)).trans pairView.symm)

theorem rotate_direction (U : Three ≃ₗ[Bit] Three) (t : Fin 8) (b : Bool) :
    rotatePairs U (pointOfNat (direction t b).val)=
      pointOfNat (direction (AnchorPrice.threeEquiv.symm (U (AnchorPrice.threeEquiv t))) b).val := by
  apply pairView.injective
  simp only [rotatePairs,LinearEquiv.trans_apply,LinearEquiv.apply_symm_apply,view_direction,
    LinearEquiv.prodCongr_apply,LinearEquiv.refl_apply,Equiv.apply_symm_apply]

private def axisAction (s : Terminal.Slot) (u : Three) : Three :=
  AnchorPrice.threeEquiv ((axes s).rotate (AnchorPrice.threeEquiv.symm u))

set_option maxHeartbeats 1200000 in
private theorem axis_laws : ∀ s,
    Function.Bijective (axisAction s) ∧
    (∀ u v,axisAction s (u+v)=axisAction s u+axisAction s v) ∧
    (∀ (r : Bit) u,axisAction s (r • u)=r • axisAction s u) := by decide +kernel

private noncomputable def axisEquiv (s : Terminal.Slot) : Three ≃ₗ[Bit] Three :=
  LinearEquiv.ofBijective
    { toFun:=axisAction s,map_add':=(axis_laws s).2.1,map_smul':=(axis_laws s).2.2 } (axis_laws s).1

private def normalAxis (s : Terminal.Slot) : Fin 3 := Fin.ofNat 3 ((axes s).normal.val-1)

private theorem normal_eq : ∀ s,BookPair.normal (normalAxis s)=(axes s).normal := by decide +kernel

private theorem axis_height : ∀ (s : Terminal.Slot) (v : Code),
    Triangle.decode ((axes s).normal) (rotatePairs (axisEquiv s) (pointOfNat v.val))=
      Triangle.decode (Triangle.Price.normal s) (pointOfNat v.val) := by decide +kernel

/-- These are the two changes of coordinates used in the physical
price transfer. The second chart may choose its fourth generator freely
subject to preserving the seven old positions. -/
theorem normalized_frames {m} (k l : Kind) (c d : Change)
    (a : Fin (OldProfile.coreScreen (core k)).size ↪ Fin m)
    (b : Fin (OldProfile.coreScreen (core l)).size ↪ Fin m)
    (al : CorePrices.aligned (core k) (core l) c d a b) :
    ∃ axis : Fin 3, ∃ P Q : Three ≃ₗ[Bit] Three,
      let L := c.basis.symm.trans (rotatePairs P)
      let R := d.basis.symm.trans (rotatePairs Q)
      (∀ w,Triangle.decode (BookPair.normal axis) (L w)=w.2) ∧
      ∀ u : Three,L (u,0)=R (u,0) := by
  obtain ⟨U,old⟩ := align_pair_frames k l c d a b al
  let t := Triangle.oldSlot c
  let P := axisEquiv t
  refine ⟨normalAxis t,P,U.trans P,?_,?_⟩
  · intro w
    change Triangle.decode (BookPair.normal (normalAxis t)) (rotatePairs (axisEquiv t) (c.basis.symm w))=w.2
    rw [normal_eq]
    have hz := axis_height t (pointCode (c.basis.symm w))
    rw [pointCode_spec] at hz
    rw [hz,show Triangle.Price.normal t=Triangle.oldNormal c from Triangle.oldSlot_normal c]
    change Triangle.decode (Triangle.oldNormal c) (c.basis.symm w)=w.2
    have eq := DFunLike.congr_fun (Triangle.decode_label ((LinearMap.snd Bit Three Bit).comp c.basis.toLinearMap)) (c.basis.symm w)
    exact eq.trans (congrArg Prod.snd (c.basis.apply_symm_apply w))
  · intro u
    apply pairView.injective
    simp only [LinearEquiv.trans_apply,rotatePairs,LinearEquiv.apply_symm_apply,LinearEquiv.prodCongr_apply,
      LinearEquiv.refl_apply]
    have left := congrArg Prod.fst (old u)
    have right := congrArg Prod.snd (old u)
    exact Prod.ext (congrArg P left.symm) right.symm

end Levine.Books
