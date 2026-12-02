import Levine.BookOldCoordinates
import Mathlib.LinearAlgebra.Projection
import Mathlib.LinearAlgebra.Isomorphisms
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-! The six old leaf-edge orientations determine the relative coordinates
of the two books. A common linear coordinate system can identify both
old planes while sending every raw two-hub pair to a two-hub pair. -/

namespace Levine.Books

open Anchor CutSpace GraphRelabel QuotientBridge SevenProduct
open scoped Classical

private def separate (v : Four) : Four := (![v.1 0,v.1 2+v.1 1,v.2],v.1 1)
private def combine (w : Four) : Four := (![w.1 0,w.2,w.1 1+w.2],w.1 2)

private def splitBook : Four ≃ₗ[Bit] Four where
  toFun := separate
  invFun := combine
  left_inv := by decide +kernel
  right_inv := by decide +kernel
  map_add' := by decide +kernel
  map_smul' := by decide +kernel

/-- The first component is the three-bit pair index. The second component
distinguishes the two hubs, and the central edge has zero pair index. -/
def pairView : Four ≃ₗ[Bit] Four := splitBook

set_option maxRecDepth 8192 in
private theorem view_slot : ∀ v : Terminal.Slot,
    ((pairView (numbered v).val).1=0 ↔ v=5) ∧
    (decide ((pairView (numbered v).val).2≠0)=secondHalf v) := by decide +kernel

theorem view_direction : ∀ (t : Fin 8) (b : Bool), pairView (pointOfNat (direction t b).val) =
    (AnchorPrice.threeEquiv t,if b then 1 else 0) := by decide +kernel

private def oldPair (c : Change) : Three →ₗ[Bit] Three :=
  (LinearMap.fst Bit Three Bit).comp (pairView.toLinearMap.comp
    (c.basis.symm.toLinearMap.comp (LinearMap.inl Bit Three Bit)))

private theorem same_coordinates {m} (k l : Kind) (c d : Change)
    (a : Fin (OldProfile.coreScreen (core k)).size ↪ Fin m)
    (b : Fin (OldProfile.coreScreen (core l)).size ↪ Fin m)
    (al : CorePrices.aligned (core k) (core l) c d a b) (u : Three) :
    (oldPair c u=0 ↔ oldPair d u=0) ∧
    (pairView (c.basis.symm (u,0))).2=(pairView (d.basis.symm (u,0))).2 := by
  by_cases hz : u=0
  · subst u
    change (oldPair c 0=0 ↔ oldPair d 0=0) ∧
      (pairView (c.basis.symm (0 : Four))).2=(pairView (d.basis.symm (0 : Four))).2
    simp
  · let pc := BookPair.pointAt c u hz
    let pd := BookPair.pointAt d u hz
    let x := numbered.symm pc
    let y := numbered.symm pd
    have eqc : (numbered x).val=c.basis.symm (u,0) := congrArg Subtype.val (numbered.apply_symm_apply pc)
    have eqd : (numbered y).val=d.basis.symm (u,0) := congrArg Subtype.val (numbered.apply_symm_apply pd)
    have pos : c.basis (numbered x).val=(u,0) := by rw [eqc,LinearEquiv.apply_symm_apply]
    have pos' : d.basis (numbered y).val=(u,0) := by rw [eqd,LinearEquiv.apply_symm_apply]
    have h := old_coordinates k l c d a b al x y (pos.trans pos'.symm) (congrArg Prod.snd pos)
    change ((pairView (c.basis.symm (u,0))).1=0 ↔ (pairView (d.basis.symm (u,0))).1=0) ∧ _
    rw [←eqc,←eqd]
    refine ⟨(view_slot x).1.trans (h.1.trans (view_slot y).1.symm),?_⟩
    have bit : ∀ x y : Bit,decide (x≠0)=decide (y≠0) → x=y := by decide
    exact bit _ _ ((view_slot x).2.trans (h.2.trans (view_slot y).2.symm))

private theorem extend_ranges (f g : Three →ₗ[Bit] Three) (same : LinearMap.ker f=LinearMap.ker g) :
    ∃ U : Three ≃ₗ[Bit] Three,∀ x,U (f x)=g x := by
  let Q := Submodule.quotEquivOfEq _ _ same
  let E := f.quotKerEquivRange.symm.trans (Q.trans g.quotKerEquivRange)
  obtain ⟨P,hP⟩ := (LinearMap.range f).exists_isCompl
  obtain ⟨S,hS⟩ := (LinearMap.range g).exists_isCompl
  have dim := E.finrank_eq
  have left := Submodule.finrank_add_eq_of_isCompl hP
  have right := Submodule.finrank_add_eq_of_isCompl hS
  let F : P ≃ₗ[Bit] S := LinearEquiv.ofFinrankEq P S (by omega)
  let U := (Submodule.prodEquivOfIsCompl _ _ hP).symm.trans
    ((E.prodCongr F).trans (Submodule.prodEquivOfIsCompl _ _ hS))
  refine ⟨U,fun x => ?_⟩
  let y : LinearMap.range f := ⟨f x,LinearMap.mem_range_self _ _⟩
  have h : f.quotKerEquivRange (Submodule.Quotient.mk x)=y := Subtype.ext rfl
  have hE : E y=⟨g x,LinearMap.mem_range_self _ _⟩ := by
    change g.quotKerEquivRange (Q (f.quotKerEquivRange.symm y))=_
    rw [←h,LinearEquiv.symm_apply_apply]
    rfl
  change U y.val=g x
  simp [U,hE]

/-- Both frames use the same original old coordinates, take the same
half of each old pair, and allow arbitrary fourth generators. -/
theorem align_pair_frames {m} (k l : Kind) (c d : Change)
    (a : Fin (OldProfile.coreScreen (core k)).size ↪ Fin m)
    (b : Fin (OldProfile.coreScreen (core l)).size ↪ Fin m)
    (al : CorePrices.aligned (core k) (core l) c d a b) :
    ∃ U : Three ≃ₗ[Bit] Three,∀ u : Three,
      (U.prodCongr (LinearEquiv.refl Bit Bit)) (pairView (d.basis.symm (u,0)))=
        pairView (c.basis.symm (u,0)) := by
  have ker : LinearMap.ker (oldPair d)=LinearMap.ker (oldPair c) := by
    ext u
    exact (same_coordinates k l c d a b al u).1.symm
  obtain ⟨U,hU⟩ := extend_ranges _ _ ker
  refine ⟨U,fun u => Prod.ext (hU u) (same_coordinates k l c d a b al u).2.symm⟩

end Levine.Books
