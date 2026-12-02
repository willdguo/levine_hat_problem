import Levine.RankSevenAmbient

/-! Packing the four-bit restriction of an annihilating character leaves
exactly the quotient coordinates free. At rank seven each independent
syndrome therefore has a tail in the ordinary 128-element cube. -/

namespace Levine.RankSeven.Ambient

open Anchor CutSpace Quotient QuotientBridge SpaceCensus GraphicMinor Finset
open RankEight.Fourier
open scoped Classical BigOperators
open private mem_space from Levine.FourSubspaces

def digit (a : Four) (h : Fin 4) : Bit :=
  if z : h.val<3 then a.1 ⟨h.val,z⟩ else a.2

private def unit (h : Fin 4) : Four :=
  (fun i=>if i.castSucc=h then 1 else 0,if (3:Fin 4)=h then 1 else 0)

private theorem unit_in_cube (r : ℕ) (h : Fin 4) :
    formal r (unit h)=coordinate (lowIndex r h) := by
  funext j
  by_cases z:j.val<3
  · simp [formal,unit,join,lowIndex,coordinate,Pi.single_apply,Fin.ext_iff,z,eq_comm]
  by_cases t:j.val=3
  · simp [formal,unit,join,lowIndex,coordinate,Pi.single_apply,Fin.ext_iff,t,eq_comm]
  · have diff : j.val≠h.val := by omega
    simp [formal,unit,join,lowIndex,coordinate,Fin.ext_iff,z,t,diff,eq_comm]

private theorem unit_value : ∀ (w : FourSubspaces.Code) h,
    FourSubspaces.functional w (unit h)=digit (pointOfNat w.val) h := by decide

theorem low_of_restriction {r : ℕ} (z : Cube (r+4)) {w : FourSubspaces.Code}
    (restriction : (pairing z).comp (formal r)=FourSubspaces.functional w) :
    low z=pointOfNat w.val := by
  have atUnit (h : Fin 4) : z (lowIndex r h)=digit (pointOfNat w.val) h := by
    calc z (lowIndex r h) = pairing z (coordinate (lowIndex r h)) := (pairing_coordinate _ _).symm
         _ = ((pairing z).comp (formal r)) (unit h) := congrArg (pairing z) (unit_in_cube _ _).symm
         _ = _ := (congrArg (fun l : Module.Dual Bit Four=>l (unit h)) restriction).trans (unit_value w h)
  apply Prod.ext
  · funext i
    simpa [low,digit] using atUnit i.castSucc
  · simpa [low,digit] using atUnit 3

def fourCode (a : Four) : FourSubspaces.Code :=
  ⟨(a.1 0).val+2*(a.1 1).val+4*(a.1 2).val+8*a.2.val,
    (by decide : ∀ v : Four,(v.1 0).val+2*(v.1 1).val+4*(v.1 2).val+8*v.2.val<16) a⟩

theorem code_point : ∀ q : FourSubspaces.Code,fourCode (pointOfNat q.val)=q := by decide
theorem point_code : ∀ a : Four,pointOfNat (fourCode a).val=a := by decide

def syndrome {r : ℕ} (z : Cube (r+4)) := fourCode (low z)

theorem syndrome_restriction {r : ℕ} (z : Cube (r+4)) :
    (pairing z).comp (formal r)=FourSubspaces.functional (syndrome z) := by
  obtain ⟨w,hw⟩ := FourSubspaces.all_functionals ((pairing z).comp (formal r))
  rw [←hw]
  congr 1
  exact ((congrArg fourCode (low_of_restriction z hw.symm)).trans (code_point w)).symm

theorem generator_tails {r k n : ℕ} (i j : Point→Fin n)
    (image : LinearMap.range (projected i j)=decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k))=r) :
    ∃ (p : FourSubspaces.Index) (u : FourSubspaces.Code→Cube r),
      ∀ x, packed r k x∈LinearMap.range (cutMap i j) ↔ ∀ w∈FourSubspaces.basis p,
        pairing (join (pointOfNat w.val) (u w)) x=0 := by
  obtain ⟨p,L,restrict,recovers⟩ := all_lifts i j image rank
  let z (w) : Cube (r+4) := dual.symm (L w)
  have represents (w) : pairing (z w)=L w := dual.apply_symm_apply _
  refine ⟨p,fun w=>tail (z w),fun x=>?_⟩
  rw [recovers]
  have eq (w) (hw : w∈FourSubspaces.basis p) : L w=pairing (join (pointOfNat w.val) (tail (z w))) := by
    have hz := low_of_restriction (z w) (w:=w) (by rw [represents]; exact restrict w hw)
    exact (represents w).symm.trans (congrArg pairing ((join_parts (z w)).symm.trans (congrArg (fun a=>join a (tail (z w))) hz)))
  exact forall_congr' fun w=>forall_congr' fun hw=>by rw [eq w hw]

theorem syndrome_injective {r : ℕ} (T : Submodule Bit (Cube (r+4)))
    (cover : T⊔LinearMap.range (formal r)=⊤) :
    Function.Injective (fun z : orthogonal T=>syndrome z.val) := by
  intro a b he
  let fa : T.dualAnnihilator := ⟨pairing a.val,a.property⟩
  let fb : T.dualAnnihilator := ⟨pairing b.val,b.property⟩
  have h := CutLifts.restriction_injective T (formal r) cover (a₁:=fa) (a₂:=fb)
  have eq : fa=fb := h ((syndrome_restriction a.val).trans ((congrArg FourSubspaces.functional he).trans
    (syndrome_restriction b.val).symm))
  exact Subtype.ext (dual.injective (congrArg Subtype.val eq))

theorem syndrome_image {r : ℕ} (T : Submodule Bit (Cube (r+4))) :
    ∃ p : FourSubspaces.Index,∀ w,FourSubspaces.has p w=true ↔
      ∃ z : orthogonal T,syndrome z.val=w := by
  let J := CutLifts.projected T (formal r)
  obtain ⟨p,h⟩ := FourSubspaces.allImages.surjective J
  change FourSubspaces.space p=J at h
  refine ⟨p,fun w=>?_⟩
  rw [←mem_space,h]
  constructor
  · rintro ⟨l,hl⟩
    let z : Cube (r+4) := dual.symm l.val
    have equiv : pairing z=l.val := dual.apply_symm_apply _
    have hz : z∈orthogonal T := by
      change pairing z∈T.dualAnnihilator
      rw [equiv];exact l.property
    have lowEq := low_of_restriction z (w:=w) (by rw [equiv];exact hl)
    exact ⟨⟨z,hz⟩,(congrArg fourCode lowEq).trans (code_point _)⟩
  · rintro ⟨z,rfl⟩
    exact ⟨⟨pairing z.val,z.property⟩,syndrome_restriction _⟩

end Levine.RankSeven.Ambient
