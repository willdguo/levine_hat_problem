import Levine.TriangleCoordinates
import Levine.TriangleOldHeads
import Levine.OrderedChart

/-! The minimizing old normal and the common set of physical heads
are transported through the same change of formal coordinates. -/

namespace Levine.Triangle

open FiniteGame Anchor CutSpace QuotientBridge QuotientSymmetry GraphRelabel
open scoped BigOperators Classical

private theorem oldNormal_ne (c : GraphRelabel.Change) : oldNormal c≠0 := by
  intro h
  have H := DFunLike.congr_fun (decode_label ((LinearMap.snd Bit Three Bit).comp c.basis.toLinearMap))
    (c.basis.symm (0,1))
  change decode (oldNormal c) _ = (c.basis (c.basis.symm (0,1))).2 at H
  rw [h,LinearEquiv.apply_symm_apply] at H
  have hz : ∀ u : Four, dot (pointOfNat 0) u=0 := by decide
  change dot (pointOfNat 0) _=(1:Bit) at H
  rw [hz] at H
  exact zero_ne_one H

noncomputable def oldSlot (c : GraphRelabel.Change) : Terminal.Slot :=
  ((by decide : ∀ r : Fin 16, r≠0 → ∃ s : Terminal.Slot, Price.normal s=r) _ (oldNormal_ne c)).choose

theorem oldSlot_normal (c : GraphRelabel.Change) : Price.normal (oldSlot c)=oldNormal c :=
  ((by decide : ∀ r : Fin 16, r≠0 → ∃ s : Terminal.Slot, Price.normal s=r) _ (oldNormal_ne c)).choose_spec

private theorem slot_number : ∀ s : Terminal.Slot, (numbered s).val=pointOfNat (Price.normal s).val := by decide

private theorem proj_slot (c : GraphRelabel.Change) (v : Point) :
    member (numbered (oldSlot c)).val v = decide ((c.basis v.val).2≠0) := by
  rw [member,slot_number,oldSlot_normal]
  have h := DFunLike.congr_fun (decode_label ((LinearMap.snd Bit Three Bit).comp c.basis.toLinearMap)) v.val
  change decode (oldNormal c) _=(c.basis v.val).2 at h
  exact congrArg (fun b : Bit => decide (b≠0)) h

private def fourthPoint : Point := ⟨(0,1),by decide⟩

private theorem fourth_point_form : linear fourthPoint.val = LinearMap.snd Bit Three Bit := by
  apply LinearMap.ext
  intro v
  rw [linear_apply]
  simp [fourthPoint,dot]

theorem changed_old_mean {n : ℕ} (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n)
    (y : Observations n) (c : GraphRelabel.Change) :
    let S := extend T y
    let i := OrderedChart.head hn g S
    let j := OrderedChart.tail hn g S
    let f := fun x => selectedLabel S (g x)
    rowMean (c.head i j) (c.head j i) (c.selector f) (numbered (oldSlot c))=exterior (halfRange hn g) T y := by
  dsimp only
  rw [row_change c _ _ _ (u:=fourthPoint) (fun v => by
    rw [proj_slot]
    simp [member,fourthPoint,dot,points]),
    ← cut_eq_row hn g _ _ _ _ (OrderedChart.range_eq hn g _) _, fourth_point_form, cut_last]

theorem oldSlot_old (c : GraphRelabel.Change) (v : Terminal.Slot) :
    SevenHat.inside (oldSlot c) v=false ↔ (c.basis (numbered v).val).2=0 := by
  have e : ∀ s v : Terminal.Slot, SevenHat.inside s v=member (numbered s).val (numbered v) := by decide
  rw [e,proj_slot]
  simp

noncomputable def anchorEdges {n : ℕ} (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n)
    (v : Point) : Fin n×Fin n :=
  OrderedChart.atWord hn g (T v.val.1)

noncomputable def anchorHeads {n : ℕ} (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n) : Set (Fin n) :=
  Price.seenTwice (fun v : Point => v.val.2=0) (anchorEdges hn g T)

structure RepeatedRealization {n : ℕ} (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n)
    (y : Observations n) where
  record : Price.Record
  registered : record.row∈Roster.records
  change : GraphRelabel.Change
  place : Fin record.graph.n ↪ Fin n
  edges : let i := OrderedChart.head hn g (extend T y)
          let j := OrderedChart.tail hn g (extend T y)
          record.graph.placement place (change.head i j) (change.head j i)

variable {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n} {y : Observations n}

theorem RepeatedRealization.of_signature (record : Price.Record) (registered : record.row∈Roster.records)
    (c : GraphRelabel.Change)
    (occurs : let i := OrderedChart.head hn g (extend T y)
              let j := OrderedChart.tail hn g (extend T y)
              (⟨record.row.orientation,record.row.stars⟩ : Terminal.Signature).Realizes
                (c.head i j) (c.head j i)) : Nonempty (RepeatedRealization hn g T y) := by
  obtain ⟨e,he⟩ := record.graph.of_realization occurs
  exact ⟨⟨record,registered,c,e,he⟩⟩

def RepeatedRealization.heads (R : RepeatedRealization hn g T y) : Fin 3 ↪ Fin n :=
  (⟨R.record.graph.heads,R.record.graph.distinct⟩ : Fin 3 ↪ Fin R.record.graph.n).trans R.place

theorem RepeatedRealization.admissible (R : RepeatedRealization hn g T y) (hT : Maximizes (halfRange hn g) T)
    (hy : 16/5<exterior (halfRange hn g) T y) : Price.normal (oldSlot R.change)∈Price.shifts := by
  let S := extend T y
  let i := OrderedChart.head hn g S
  let j := OrderedChart.tail hn g S
  let f := fun x => selectedLabel S (g x)
  have rows := bounds_change R.change i j f (physical_bounds hn g hT y i j f (OrderedChart.range_eq hn g _)).1
  exact R.record.admissible R.registered _ _ _ _ rows R.place R.edges _ (changed_old_mean hn g T y _) hy

theorem RepeatedRealization.heads_fixed (R : RepeatedRealization hn g T y) (hT : Maximizes (halfRange hn g) T)
    (hy : 16/5<exterior (halfRange hn g) T y) : Set.range R.heads=anchorHeads hn g T := by
  let c := R.change
  let S := extend T y
  let i := OrderedChart.head hn g S
  let j := OrderedChart.tail hn g S
  let old (v : Terminal.Slot) := SevenHat.inside (oldSlot c) v=false
  let p := numbered.trans (points c.basis)
  let canon (v : Terminal.Slot) := (c.head i j (numbered v),c.head j i (numbered v))
  have hp (v : Terminal.Slot) : old v ↔ (p v).val.2=0 := oldSlot_old c v
  have observed (v : Point) (hv : v.val.2=0) : (i v,j v)=anchorEdges hn g T v := by
    have e : S v.val=T v.val.1 := by simp [S,extend,hv]
    simp [i,j,OrderedChart.head,OrderedChart.tail,e,anchorEdges]
  have he (k : Fin n) (v : Terminal.Slot) (hv : old v) :
      Price.incident k (canon v) ↔ Price.incident k (anchorEdges hn g T (p v)) := by
    rw [← observed _ ((hp v).mp hv)]
    cases h : c.swap (numbered v) <;> simp [canon,GraphRelabel.Change.head,h,p,Price.incident,or_comm]
  have record := R.record.graph.old_heads R.registered R.place _ _ R.edges _ (R.admissible hT hy)
  change Price.seenTwice old canon = Set.range R.heads at record
  exact record.symm.trans (Price.seenTwice_transport p old _ canon _ hp he)

end Levine.Triangle
