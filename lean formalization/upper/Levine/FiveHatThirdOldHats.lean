import Levine.FiveHatThirdChart
import Levine.FiveHatOldHats

/-! The seven old arrows have the same physical endpoints in every
extension of an anchor. Their count separates distinct from merged
normals for all three five-vertex graphs. -/

namespace Levine.FiveHats.Third

open Anchor CutSpace FiniteGame Finset GraphRelabel Joint QuotientBridge QuotientSymmetry
open Exclusions (Slot)
open scoped Classical

structure GraphChart {n : ℕ} (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n)
    (y : Observations n) where
  shape : Fin 3
  change : Change
  hats : Head ↪ Fin n
  placed : let i := OrderedChart.head hn g (extend T y)
           let j := OrderedChart.tail hn g (extend T y)
           Exclusions.Realizes shape hats (change.head i j) (change.head j i)

variable {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y z : Observations n} {s : Bool}

def fromCycle (C : CycleChart hn g T y s) : GraphChart hn g T y :=
  ⟨cycleShape s,C.change,C.hats,C.placed⟩

def fromThird (C : Chart hn g T y) : GraphChart hn g T y :=
  ⟨2,C.change,C.hats,C.placed⟩

def vertices (sh : Fin 3) (a : Distinct.Label) : Finset Head :=
  univ.filter fun i => ∃ v : Slot, SevenHat.oddDot a.val (v.val+1) = false ∧
    ((Exclusions.edge sh v).1 = i ∨ (Exclusions.edge sh v).2 = i)

private noncomputable def seen (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n)
    (i : Fin n) : Prop := ∃ p : Point, p.val.2 = 0 ∧
    ((OrderedChart.atWord hn g (T p.val.1)).1 = i ∨ (OrderedChart.atWord hn g (T p.val.1)).2 = i)

private theorem old_slot (c : GraphRelabel.Change) (v : Slot) :
    SevenHat.oddDot (Triangle.oldNormal c).val (v.val+1) = false ↔
      (points c.basis (numbered v)).val.2 = 0 := by
  rw [← Triangle.oldSlot_normal c]
  exact Triangle.oldSlot_old c v

private theorem observed_edge (C : GraphChart hn g T y) (v : Slot) (k : Fin n) :
    let p := points C.change.basis (numbered v)
    let z := OrderedChart.atWord hn g ((extend T y) p.val)
    (C.hats (Exclusions.edge C.shape v).1 = k ∨ C.hats (Exclusions.edge C.shape v).2 = k) ↔
      z.1 = k ∨ z.2 = k := by
  have h := C.placed v
  cases hs : C.change.swap (numbered v) <;>
    simp only [Change.head,hs,Bool.false_eq_true,if_false,if_true] at h <;>
    simp only [← h.1,← h.2,OrderedChart.head,OrderedChart.tail,or_comm]

private theorem mem_seen (C : GraphChart hn g T y) (k : Fin n) :
    k ∈ (vertices C.shape (Triangle.oldNormal C.change)).map C.hats ↔ seen hn g T k := by
  constructor
  · intro hk
    obtain ⟨j,hj,hk⟩ := mem_map.mp hk
    obtain ⟨v,hv,he⟩ := (mem_filter.mp hj).2
    let p := points C.change.basis (numbered v)
    have hh : p.val.2 = 0 := (old_slot C.change v).mp hv
    have endp : C.hats (Exclusions.edge C.shape v).1 = k ∨
        C.hats (Exclusions.edge C.shape v).2 = k := by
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
    have he : C.hats (Exclusions.edge C.shape v).1 = k ∨
        C.hats (Exclusions.edge C.shape v).2 = k := by
      apply (observed_edge C v k).mpr
      rw [pec]
      simpa only [extend,LinearMap.coe_mk,AddHom.coe_mk,hp,zero_smul,zero_add,add_zero] using edge
    rcases he with h|h
    · exact mem_map.mpr ⟨_,mem_filter.mpr ⟨mem_univ _,v,hv,Or.inl rfl⟩,h⟩
    · exact mem_map.mpr ⟨_,mem_filter.mpr ⟨mem_univ _,v,hv,Or.inr rfl⟩,h⟩

theorem GraphChart.same_hats (A : GraphChart hn g T y) (B : GraphChart hn g T z) :
    (vertices A.shape (Triangle.oldNormal A.change)).map A.hats =
    (vertices B.shape (Triangle.oldNormal B.change)).map B.hats := by
  ext i
  rw [mem_seen,mem_seen]

noncomputable def oldHatCount (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n) : ℕ :=
  (univ.filter (seen hn g T)).card

theorem GraphChart.count (C : GraphChart hn g T y) :
    oldHatCount hn g T = (vertices C.shape (Triangle.oldNormal C.change)).card := by
  have h : (vertices C.shape (Triangle.oldNormal C.change)).map C.hats=univ.filter (seen hn g T) := by
    ext k
    rw [mem_seen]
    simp
  rw [oldHatCount,←h,Finset.card_map]

private theorem cycle_distinct_count : ∀ s a, (vertices (cycleShape s) (distinctNormal s a)).card = 5 :=
  by decide +kernel

private theorem cycle_merged_count : ∀ s a, (vertices (cycleShape s) (Paired.mergedNormal a)).card = 4 :=
  by decide +kernel

private theorem third_count : ∀ a, (vertices 2 (normal a)).card = if (pair a).isSome then 4 else 5 :=
  by decide +kernel

theorem card_distinct_cycle (C : CycleChart hn g T y s) (a : Fin 5) (old : Triangle.oldNormal C.change=distinctNormal s a) :
    oldHatCount hn g T=5 := by
  rw [(fromCycle C).count]
  change (vertices (cycleShape s) (Triangle.oldNormal C.change)).card=5
  rw [old,cycle_distinct_count]

theorem card_merged_cycle (C : CycleChart hn g T y s) (a : Fin 5) (old : Triangle.oldNormal C.change=Paired.mergedNormal a) :
    oldHatCount hn g T=4 := by
  rw [(fromCycle C).count]
  change (vertices (cycleShape s) (Triangle.oldNormal C.change)).card=4
  rw [old,cycle_merged_count]

theorem Chart.card_normal (C : Chart hn g T y) (a : Normal) (old : Triangle.oldNormal C.change=normal a) :
    oldHatCount hn g T=if (pair a).isSome then 4 else 5 := by
  rw [(fromThird C).count]
  change (vertices 2 (Triangle.oldNormal C.change)).card=_
  rw [old,third_count]

end Levine.FiveHats.Third
