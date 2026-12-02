import Levine.FiveHatPhysicalCuts
import Levine.FiveHatOldVertices

/-! The seven common old arrows determine a physical set of hats.
On a distinct cyclic normal this set has cardinality five, and on a
merged normal it has cardinality four. -/

namespace Levine.FiveHats.Joint

open Anchor CutSpace FiniteGame Finset GraphRelabel QuotientBridge QuotientSymmetry
open Exclusions (Slot)
open scoped Classical

variable {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y z : Observations n} {s t : Bool}

private noncomputable def seen (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n)
    (i : Fin n) : Prop := ∃ p : Point, p.val.2 = 0 ∧
    ((OrderedChart.atWord hn g (T p.val.1)).1 = i ∨ (OrderedChart.atWord hn g (T p.val.1)).2 = i)

private theorem old_slot (c : GraphRelabel.Change) (v : Slot) :
    SevenHat.oddDot (Triangle.oldNormal c).val (v.val+1) = false ↔
      (points c.basis (numbered v)).val.2 = 0 := by
  rw [← Triangle.oldSlot_normal c]
  exact Triangle.oldSlot_old c v

private theorem observed_edge (C : CycleChart hn g T y s) (v : Slot) (k : Fin n) :
    let p := points C.change.basis (numbered v)
    let z := OrderedChart.atWord hn g ((extend T y) p.val)
    (C.hats (Exclusions.edge (cycleShape s) v).1 = k ∨ C.hats (Exclusions.edge (cycleShape s) v).2 = k) ↔
      z.1 = k ∨ z.2 = k := by
  have h := C.placed v
  cases hs : C.change.swap (numbered v) <;>
    simp only [Change.head,hs,Bool.false_eq_true,if_false,if_true] at h <;>
    simp only [← h.1,← h.2,OrderedChart.head,OrderedChart.tail,or_comm]

private theorem mem_seen (C : CycleChart hn g T y s) (k : Fin n) :
    k ∈ (oldVertices s (Triangle.oldNormal C.change)).map C.hats ↔ seen hn g T k := by
  constructor
  · intro hk
    obtain ⟨j,hj,hk⟩ := mem_map.mp hk
    obtain ⟨v,hv,he⟩ := (mem_filter.mp hj).2
    let p := points C.change.basis (numbered v)
    have hh : p.val.2 = 0 := (old_slot C.change v).mp hv
    have endp : C.hats (Exclusions.edge (cycleShape s) v).1 = k ∨
        C.hats (Exclusions.edge (cycleShape s) v).2 = k := by
      rcases he with e|e
      · exact Or.inl ((congrArg C.hats e).trans hk)
      · exact Or.inr ((congrArg C.hats e).trans hk)
    have ho := (observed_edge C v k).mp endp
    have ident : extend T y p.val = T p.val.1 := by simp [extend,hh]
    change (OrderedChart.atWord hn g ((extend T y) p.val)).1=k ∨
      (OrderedChart.atWord hn g ((extend T y) p.val)).2=k at ho
    exact ⟨p,hh,ident ▸ ho⟩
  · rintro ⟨p,hp,edge⟩
    let e := numbered.trans (points C.change.basis)
    let v := e.symm p
    have pec : points C.change.basis (numbered v) = p := e.apply_symm_apply p
    have hv := (old_slot C.change v).mpr (by rw [pec]; exact hp)
    have he : C.hats (Exclusions.edge (cycleShape s) v).1 = k ∨
        C.hats (Exclusions.edge (cycleShape s) v).2 = k := by
      apply (observed_edge C v k).mpr
      rw [pec]
      simpa only [extend,LinearMap.coe_mk,AddHom.coe_mk,hp,zero_smul,zero_add,add_zero] using edge
    rcases he with h|h
    · exact mem_map.mpr ⟨_,mem_filter.mpr ⟨mem_univ _,v,hv,Or.inl rfl⟩,h⟩
    · exact mem_map.mpr ⟨_,mem_filter.mpr ⟨mem_univ _,v,hv,Or.inr rfl⟩,h⟩

theorem CycleChart.old_hats (A : CycleChart hn g T y s) (B : CycleChart hn g T z t) :
    (oldVertices s (Triangle.oldNormal A.change)).map A.hats =
      (oldVertices t (Triangle.oldNormal B.change)).map B.hats := by
  ext k
  rw [mem_seen,mem_seen]

theorem CycleChart.no_mixed_normals (A : CycleChart hn g T y s) (B : CycleChart hn g T z t)
    (a b : Fin 5) (merged : Triangle.oldNormal A.change = Paired.mergedNormal a)
    (distinct : Triangle.oldNormal B.change = distinctNormal t b) : False := by
  have h := A.old_hats B
  rw [merged,distinct] at h
  exact old_vertices_separate A.hats B.hats s t a b h

end Levine.FiveHats.Joint
