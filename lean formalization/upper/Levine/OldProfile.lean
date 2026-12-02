import Levine.TriangleGeometry

/-! An old triangle side is witnessed by two distinct slots with the
same unordered endpoints. These incidences belong to the fixed anchor. -/

namespace Levine.OldProfile

open Anchor CutSpace FiniteGame QuotientBridge QuotientSymmetry Finset
open scoped BigOperators

def joins {I : Type*} (edge : I × I) (a b : I) : Prop :=
  (edge.1 = a ∧ edge.2 = b) ∨ (edge.1 = b ∧ edge.2 = a)

instance {I : Type*} [DecidableEq I] (e : I × I) (a b : I) : Decidable (joins e a b) := by
  unfold joins
  infer_instance

def twice {I V : Type*} (old : V → Prop) (edge : V → I × I) (a b : I) : Prop :=
  ∃ v w, v ≠ w ∧ old v ∧ old w ∧ joins (edge v) a b ∧ joins (edge w) a b

def triangle {I V : Type*} (old : V → Prop) (edge : V → I × I) : Prop :=
  ∃ a b c, a ≠ b ∧ b ≠ c ∧ a ≠ c ∧ twice old edge a b ∧ twice old edge b c ∧ twice old edge a c

theorem transport {I V W : Type*} (p : V ≃ W) (old : V → Prop) (old' : W → Prop)
    (edge : V → I × I) (edge' : W → I × I) (ho : ∀ v, old v ↔ old' (p v))
    (he : ∀ v, old v → ∀ a b, joins (edge v) a b ↔ joins (edge' (p v)) a b) :
    triangle old edge ↔ triangle old' edge' := by
  have hd (a b : I) : twice old edge a b ↔ twice old' edge' a b := by
    constructor
    · rintro ⟨v,w,hvw,hv,hw,ev,ew⟩
      exact ⟨p v,p w,p.injective.ne hvw,(ho v).mp hv,(ho w).mp hw,(he v hv _ _).mp ev,(he w hw _ _).mp ew⟩
    · rintro ⟨v,w,hvw,hv,hw,ev,ew⟩
      obtain ⟨v,rfl⟩ := p.surjective v
      obtain ⟨w,rfl⟩ := p.surjective w
      have h₁ := (ho v).mpr hv
      have h₂ := (ho w).mpr hw
      exact ⟨v,w,fun h => hvw (congrArg p h),h₁,h₂,(he v h₁ _ _).mpr ev,(he w h₂ _ _).mpr ew⟩
  simp only [triangle,hd]

theorem reflect {I J V : Type*} (e : I ↪ J) (old : V → Prop) (edge : V → I × I)
    (hh : triangle old (fun v => (e (edge v).1,e (edge v).2))) : triangle old edge := by
  obtain ⟨a,b,c,hab,hbc,hac,dab,dbc,dac⟩ := hh
  have inRange {u v : J} (h : twice old (fun t => (e (edge t).1,e (edge t).2)) u v) :
      u ∈ Set.range e ∧ v ∈ Set.range e := by
    obtain ⟨s,_,_,_,_,h',_⟩ := h
    rcases h' with ⟨h₁,h₂⟩|⟨h₁,h₂⟩ <;> exact ⟨⟨_,by assumption⟩,⟨_,by assumption⟩⟩
  obtain ⟨a,rfl⟩ := (inRange dab).1
  obtain ⟨b,rfl⟩ := (inRange dab).2
  obtain ⟨c,rfl⟩ := (inRange dbc).2
  have keep {u v : I} (h : twice old (fun t => (e (edge t).1,e (edge t).2)) (e u) (e v)) :
      twice old edge u v := by
    obtain ⟨s,t,hst,hs,ht,h₁,h₂⟩ := h
    exact ⟨s,t,hst,hs,ht,by simpa only [joins,Function.Embedding.apply_eq_iff_eq] using h₁,
      by simpa only [joins,Function.Embedding.apply_eq_iff_eq] using h₂⟩
  exact ⟨a,b,c,fun h => hab (congrArg e h),fun h => hbc (congrArg e h),fun h => hac (congrArg e h),
    keep dab,keep dbc,keep dac⟩

def old (s v : Terminal.Slot) : Prop := SevenHat.inside s v = false

instance (s v : Terminal.Slot) : Decidable (old s v) := by unfold old; infer_instance

def count {I : Type*} [DecidableEq I] (s : Terminal.Slot) (edge : Terminal.Slot → I × I) (a b : I) :=
  (univ.filter (fun v => old s v ∧ joins (edge v) a b)).card

theorem twice_count {I : Type*} [DecidableEq I] (s : Terminal.Slot) (edge : Terminal.Slot → I × I) (a b : I) :
    twice (old s) edge a b ↔ 1 < count s edge a b := by
  simp only [count,Finset.one_lt_card,mem_filter,mem_univ,true_and]
  constructor
  · rintro ⟨v,w,hvw,hv,hw,ev,ew⟩
    exact ⟨v,⟨hv,ev⟩,w,⟨hw,ew⟩,hvw⟩
  · rintro ⟨v,⟨hv,ev⟩,w,⟨hw,ew⟩,hvw⟩
    exact ⟨v,w,hvw,hv,hw,ev,ew⟩

private theorem repeated_arcs : ∀ s : Terminal.Slot, Triangle.Price.normal s ∈ Triangle.Price.shifts →
    ∀ a b : Fin 3, a < b → ∃ v w : Terminal.Slot, v ≠ w ∧ old s v ∧ old s w ∧
      Triangle.Price.arc v = some (a,b) ∧ Triangle.Price.arc w = some (a,b) := by decide

theorem fixed_profile {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y : Observations n} (R : Triangle.RepeatedRealization hn g T y)
    (hT : Maximizes (halfRange hn g) T) (hy : 16/5 < exterior (halfRange hn g) T y) :
    triangle (fun v : Point => v.1.2=0) (Triangle.anchorEdges hn g T) := by
  let d := R.change
  let S := extend T y
  let i := OrderedChart.head hn g S
  let j := OrderedChart.tail hn g S
  let e (v : Terminal.Slot) := (d.head i j (numbered v),d.head j i (numbered v))
  let p := numbered.trans (points d.basis)
  have ho (v : Terminal.Slot) : old (Triangle.oldSlot d) v ↔ (p v).val.2=0 := Triangle.oldSlot_old d v
  have he (v : Terminal.Slot) (h : old (Triangle.oldSlot d) v) (a b : Fin n) :
      joins (e v) a b ↔ joins (Triangle.anchorEdges hn g T (p v)) a b := by
    have obs : S (p v).val=T (p v).val.1 := by simp [S,extend,(ho v).mp h]
    cases hd : d.swap (numbered v) <;>
      simp [e,GraphRelabel.Change.head,hd,i,j,OrderedChart.head,OrderedChart.tail,
        Triangle.anchorEdges,p,joins,show S (points d.basis (numbered v)).val=T (p v).val.1 from obs,
        or_comm,and_comm]
  apply (transport p _ _ _ _ ho he).mp
  have side (a b : Fin 3) (hab : a<b) : twice (old (Triangle.oldSlot d)) e (R.heads a) (R.heads b) := by
    obtain ⟨v,w,hvw,hv,hw,ev,ew⟩ := repeated_arcs _ (R.admissible hT hy) _ _ hab
    have exactEdge (t : Terminal.Slot) (ht : Triangle.Price.arc t = some (a,b)) :
        joins (e t) (R.heads a) (R.heads b) := by
      have hp := Triangle.Price.at_arc R.registered R.record.graph t ht
      have h := R.edges t
      rw [hp] at h
      exact Or.inl h
    exact ⟨v,w,hvw,hv,hw,exactEdge v ev, exactEdge w ew⟩
  exact ⟨R.heads 0,R.heads 1,R.heads 2,R.heads.injective.ne (by decide),R.heads.injective.ne (by decide),
    R.heads.injective.ne (by decide),side 0 1 (by decide),side 1 2 (by decide),side 0 2 (by decide)⟩

end Levine.OldProfile
