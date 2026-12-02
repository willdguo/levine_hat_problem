import Levine.ProfileScreen

/-! Compare signs on a single old slot of two extensions, including a
change of basis, a shift of the signs, and a common reversal of arrows. -/

namespace Levine.Collision

open FiniteGame Anchor CutSpace QuotientBridge QuotientSymmetry GraphRelabel Terminal
open scoped BigOperators Classical

abbrev point (d : Change) := numbered.trans (points d.basis)

noncomputable def edge {n : ℕ} (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n)
    (z : Observations n) (d : Change) (v : Slot) :=
  let i := OrderedChart.head hn g (extend T z)
  let j := OrderedChart.tail hn g (extend T z)
  (d.head i j (numbered v),d.head j i (numbered v))

def read {n : ℕ} (g : Strategy n) (T : Three →ₗ[Bit] Observations n) (z : Observations n) (d : Change) :=
  d.selector (fun x => selectedLabel (extend T z) (g x))

noncomputable def cost {n : ℕ} (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n)
    (z : Observations n) (d : Change) (x : Word n) (v : Slot) : ℤ :=
  let i := OrderedChart.head hn g (extend T z)
  let j := OrderedChart.tail hn g (extend T z)
  value (d.head i j) (d.head j i) (read g T z d) x (numbered v)

theorem incidence {n : ℕ} (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n)
    (z : Observations n) (d : Change) {v : Slot} (hv : OldProfile.old (Triangle.oldSlot d) v) (k : Fin n) :
    Triangle.Price.incident k (edge hn g T z d v) ↔
      Triangle.Price.incident k (Triangle.anchorEdges hn g T (point d v)) := by
  have h : (point d v).val.2=0 := (Triangle.oldSlot_old d v).mp hv
  have obs : extend T z (point d v).val=T (point d v).val.1 := by
    change T (point d v).val.1 + (point d v).val.2 • z = _
    rw [h,zero_smul,add_zero]
  cases hd : d.swap (numbered v) <;>
    simp [edge,Change.head,hd,OrderedChart.head,OrderedChart.tail,Triangle.anchorEdges,point,
      show extend T z (points d.basis (numbered v)).val=T (point d v).val.1 from obs,
      Triangle.Price.incident,or_comm]

theorem old_heads {n : ℕ} (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n)
    (z : Observations n) (d : Change) :
    Triangle.Price.seenTwice (OldProfile.old (Triangle.oldSlot d)) (edge hn g T z d) =
      Triangle.anchorHeads hn g T :=
  Triangle.Price.seenTwice_transport (point d) _ _ _ _ (Triangle.oldSlot_old d)
    (fun k _ hv => incidence hn g T z d hv k)

theorem old_cost {n : ℕ} (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n)
    (z : Observations n) (d : Change) (x : Word n) {v : Slot} (hv : OldProfile.old (Triangle.oldSlot d) v) :
    cost hn g T z d x v =
      let p := point d v
      let e := Triangle.anchorEdges hn g T p
      (indicator (d.word x e.1) - indicator (d.word x e.2)) * hatCharacter ((T p.val.1) (g (d.word x))) := by
  have h : (point d v).val.2=0 := (Triangle.oldSlot_old d v).mp hv
  have obs : extend T z (points d.basis (numbered v)).val=T (point d v).val.1 := by
    change T (point d v).val.1 + (point d v).val.2 • z = _
    rw [h,zero_smul,add_zero]
  unfold cost read
  rw [value_change]
  simp only [value,OrderedChart.head,OrderedChart.tail,selectedLabel,
    LinearMap.comp_apply,LinearMap.proj_apply,obs,Triangle.anchorEdges]

theorem word_word {n : ℕ} (d : Change) (x : Word n) : d.word (d.word x)=x := by
  cases h : d.reverseAll <;> simp [Change.word,h]

private def smallOutside (r : Triangle.Roster.Record) : Bool := decide
  (∀ v : Slot, Triangle.Price.arc v=none → ∀ a b : Fin 3,
    Triangle.Roster.ends r (v.val+1) ≠ [r.heads a,r.heads b])

private theorem all_small_outside : Triangle.Roster.records.all smallOutside=true := by rfl

private theorem arc_of_heads {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y : Observations n} (R : Triangle.RepeatedRealization hn g T y) (v : Slot)
    (hi : (edge hn g T y R.change v).1 ∈ Set.range R.heads)
    (hj : (edge hn g T y R.change v).2 ∈ Set.range R.heads) :
    ∃ a b, Triangle.Price.arc v=some (a,b) := by
  obtain ⟨a,ha⟩ := hi
  obtain ⟨b,hb⟩ := hj
  obtain ⟨h₁,h₂⟩ := R.edges v
  have ea : R.record.graph.heads a = (R.record.graph.edge v).1 := R.place.injective (ha.trans h₁)
  have eb : R.record.graph.heads b = (R.record.graph.edge v).2 := R.place.injective (hb.trans h₂)
  cases h : Triangle.Price.arc v with
  | some p => exact ⟨p.1,p.2,rfl⟩
  | none =>
    have check := List.all_eq_true.mp all_small_outside R.record.row R.registered
    have out := of_decide_eq_true (p := ∀ v : Slot, Triangle.Price.arc v=none → ∀ a b : Fin 3,
      Triangle.Roster.ends R.record.row (v.val+1) ≠ [R.record.row.heads a,R.record.row.heads b]) check
    exact (out v h a b (by rw [R.record.graph.edges_eq,← ea,← eb,R.record.graph.heads_eq,
      R.record.graph.heads_eq])).elim

private theorem target_nonnegative : ∀ (v : Slot) (a b : Fin 3), Triangle.Price.arc v=some (a,b) →
    ∀ (h : Word 3) (r : Fin 16), ¬Triangle.Price.wrong h r →
    0 ≤ (indicator (h a) - indicator (h b))*Triangle.Local.phase r (v.val+1) := by
  unfold Triangle.Price.wrong
  decide

def mistake {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n} {y : Observations n}
    (R : Triangle.RepeatedRealization hn g T y) (x : Word n) : Prop :=
  Triangle.Price.wrong (Triangle.Price.hats R.heads x) (SevenPhysical.label (read g T y R.change x))

theorem good_cost {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y : Observations n} (R : Triangle.RepeatedRealization hn g T y) (v : Slot) (x : Word n)
    (hi : (edge hn g T y R.change v).1 ∈ Set.range R.heads)
    (hj : (edge hn g T y R.change v).2 ∈ Set.range R.heads) (good : ¬mistake R x) :
    0 ≤ cost hn g T y R.change x v := by
  obtain ⟨a,b,ab⟩ := arc_of_heads R v hi hj
  have ev := Triangle.Price.at_arc R.registered R.record.graph v ab
  obtain ⟨hi',hj'⟩ := R.edges v
  rw [ev] at hi' hj'
  have h := target_nonnegative v a b ab _ _ good
  simpa only [cost,value,hi',hj',Triangle.Local.phase,SevenPhysical.label_sign,
    Triangle.Price.hats,Triangle.RepeatedRealization.heads,Function.Embedding.trans_apply,
    Function.Embedding.coeFn_mk] using h

end Levine.Collision
