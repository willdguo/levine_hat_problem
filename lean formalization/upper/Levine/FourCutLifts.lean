import Levine.FourSubspaces
import Levine.CutLifts

/-! The 67 four-bit images and their listed generators suffice for the
physical cut-space search. Every actual cut space is the common kernel
of a compatible lift of the generators of one row. -/

namespace Levine.FourSubspaces

open Anchor CutSpace QuotientBridge
open scoped Classical

theorem physical_candidates_with_image {E : Type*} [AddCommGroup E] [Module Bit E]
    (S : Submodule Bit E) (ι : Four →ₗ[Bit] E) (h : S ⊔ LinearMap.range ι = ⊤) :
    ∃ (i : Index) (L : Code → Module.Dual Bit E),
      space i = CutLifts.projected S ι ∧
      (∀ w∈basis i, (L w).comp ι=functional w) ∧
      ∀ x, x∈S ↔ ∀ w∈basis i, L w x=0 := by
  classical
  let J := CutLifts.projected S ι
  let F := CutLifts.lift S ι h
  obtain ⟨i,hi⟩ := allImages.surjective J
  change space i=J at hi
  have inside (w) (hw : w∈basis i) : functional w∈J := by
    rw [←hi,←span_basis]
    exact Submodule.subset_span ⟨w,hw,rfl⟩
  let L := fun w => if hw : functional w∈J then F ⟨functional w,hw⟩ else 0
  have act (w) (hw : functional w∈J) : L w=F ⟨functional w,hw⟩ := dif_pos hw
  refine ⟨i,L,hi,fun w hw => ?_,fun x => ?_⟩
  · rw [act w (inside w hw)]
    exact CutLifts.lift_restrict S ι h _
  · rw [CutLifts.mem_iff_lifts_zero S ι h x]
    constructor
    · intro all w hw
      rw [act w (inside w hw)]
      exact all _
    · intro generators
      let f : J →ₗ[Bit] Bit := (Module.Dual.eval Bit E x).comp F
      let K := (LinearMap.ker f).map J.subtype
      have le : space i ≤ K := by
        rw [←span_basis]
        apply Submodule.span_le.mpr
        rintro _ ⟨w,hw,rfl⟩
        refine ⟨⟨functional w,inside w hw⟩,?_,rfl⟩
        change F ⟨functional w,inside w hw⟩ x=0
        rw [←act w (inside w hw)]
        exact generators w hw
      intro p
      have pin : p.val∈space i := by rw [hi]; exact p.property
      obtain ⟨q,hq,same⟩ := le pin
      have eq : q=p := Subtype.ext same
      subst q
      exact hq

theorem physical_candidates {E : Type*} [AddCommGroup E] [Module Bit E]
    (S : Submodule Bit E) (ι : Four →ₗ[Bit] E) (h : S ⊔ LinearMap.range ι = ⊤) :
    ∃ (i : Index) (L : Code → Module.Dual Bit E),
      (∀ w∈basis i, (L w).comp ι=functional w) ∧
      ∀ x, x∈S ↔ ∀ w∈basis i, L w x=0 := by
  obtain ⟨i,L,_,restrictions,kernels⟩ := physical_candidates_with_image S ι h
  exact ⟨i,L,restrictions,kernels⟩

def simplex : Four →ₗ[Bit] (Point → Bit) where
  toFun t v := dot t v.val
  map_add' a b := funext (fun v => dot_add a b v.val)
  map_smul' a b := funext (fun v => dot_smul a b v.val)

/-- This is the subspace tested in the high-rank census for the
actual fifteen endpoints of an arbitrary physical chart. -/
theorem every_physical_cut_space {n : ℕ} (i j : Point → Fin n) :
    let S := LinearMap.range (cutMap i j)
    let W := S ⊔ LinearMap.range simplex
    let ι := simplex.codRestrict W (fun d => (show LinearMap.range simplex ≤ W from le_sup_right)
      (LinearMap.mem_range_self simplex d))
    ∃ (k : Index) (L : Code → Module.Dual Bit W),
      (∀ w∈basis k,(L w).comp ι=functional w) ∧
      ∀ x : W, x.val∈S ↔ ∀ w∈basis k,L w x=0 := by
  dsimp only
  exact physical_candidates _ _ (CutLifts.span_inside (LinearMap.range (cutMap i j)) simplex)

end Levine.FourSubspaces
