import Levine.TriangleOldNormal

/-! The seven old anchor edges identify the three physical input hats
even when the chart is written in a different formal basis. -/

namespace Levine.Triangle.Price

open Terminal Anchor CutSpace QuotientBridge Finset

def incident {ι : Type*} (j : ι) (edge : ι × ι) := j=edge.1 ∨ j=edge.2

/-- A label belongs to this set when two distinct old slots see it. -/
def seenTwice {ι V : Type*} (old : V → Prop) (edge : V → ι × ι) : Set ι :=
  {j | ∃ v w, v≠w ∧ old v ∧ old w ∧ incident j (edge v) ∧ incident j (edge w)}

theorem seenTwice_transport {ι V W : Type*} (p : V ≃ W) (old : V → Prop) (old' : W → Prop)
    (edge : V → ι × ι) (edge' : W → ι × ι) (hp : ∀ v, old v ↔ old' (p v))
    (he : ∀ j v, old v → (incident j (edge v) ↔ incident j (edge' (p v)))) :
    seenTwice old edge=seenTwice old' edge' := by
  ext j
  constructor
  · rintro ⟨v,w,ne,hv,hw,iv,iw⟩
    exact ⟨p v,p w,fun h => ne (p.injective h),(hp v).mp hv,(hp w).mp hw,
      (he j v hv).mp iv,(he j w hw).mp iw⟩
  · rintro ⟨v,w,ne,hv,hw,iv,iw⟩
    obtain ⟨v,rfl⟩ := p.surjective v
    obtain ⟨w,rfl⟩ := p.surjective w
    have hv' := (hp v).mpr hv
    have hw' := (hp w).mpr hw
    exact ⟨v,w,fun h => ne (congrArg p h),hv',hw',(he j v hv').mpr iv,(he j w hw').mpr iw⟩

private theorem lone_old_slot : ∀ (s : Terminal.Slot), normal s∈shifts → ∀ v w : Terminal.Slot,
    SevenHat.inside s v=false → SevenHat.inside s w=false → arc v=none → arc w=none → v=w := by decide

private def touches (v : Terminal.Slot) (k : Fin 3) : Bool :=
  match arc v with | none => false | some (a,b) => decide (k=a ∨ k=b)

private theorem touches_arc {v : Terminal.Slot} {k : Fin 3} (h : touches v k=true) :
    ∃ a b : Fin 3, arc v=some (a,b) ∧ (k=a ∨ k=b) := by
  cases hv : arc v with
  | none => simp [touches,hv] at h
  | some p =>
    obtain ⟨a,b⟩ := p
    exact ⟨a,b,rfl,by simpa [touches,hv] using h⟩

private theorem old_repetitions : ∀ s : Terminal.Slot, normal s∈shifts → ∀ k : Fin 3,
    ∃ v w : Terminal.Slot, v≠w ∧ SevenHat.inside s v=false ∧ SevenHat.inside s w=false ∧
      touches v k=true ∧ touches w k=true := by decide

/-- For every record with an admissible normal, the vertices seen at
least twice among the seven old slot edges are exactly its three heads. -/
theorem Graph.old_heads {r : Roster.Record} (G : Graph r) (hr : r∈Roster.records)
    {n : ℕ} (e : Fin G.n ↪ Fin n) (i j : Point → Fin n) (place : G.placement e i j)
    (s : Terminal.Slot) (admissible : normal s∈shifts) :
    seenTwice (fun v => SevenHat.inside s v=false) (fun v => (i (numbered v),j (numbered v))) =
      Set.range (e ∘ G.heads) := by
  have edge (v : Terminal.Slot) {a b : Fin 3} (h : arc v=some (a,b)) :
      (i (numbered v),j (numbered v)) = (e (G.heads a),e (G.heads b)) := by
    obtain ⟨h₁,h₂⟩ := place v
    rw [h₁,h₂,at_arc hr G v h]
  have outside (v : Terminal.Slot) (k : Fin n) (out : k∉Set.range (e ∘ G.heads))
      (inc : incident k (i (numbered v),j (numbered v))) : arc v=none := by
    cases hv : arc v with
    | none => rfl
    | some p =>
      obtain ⟨a,b⟩ := p
      rw [edge v hv] at inc
      rcases inc with ha | hb
      · exact False.elim (out ⟨a,ha.symm⟩)
      · exact False.elim (out ⟨b,hb.symm⟩)
  ext k
  constructor
  · rintro ⟨v,w,ne,hv,hw,iv,iw⟩
    by_contra h
    exact ne (lone_old_slot s admissible v w hv hw (outside v k h iv) (outside w k h iw))
  · rintro ⟨t,rfl⟩
    obtain ⟨v,w,ne,hv,hw,tv,tw⟩ := old_repetitions s admissible t
    obtain ⟨a,b,av,dv⟩ := touches_arc tv
    obtain ⟨c,d,aw,dw⟩ := touches_arc tw
    refine ⟨v,w,ne,hv,hw,?_,?_⟩
    · change incident (e (G.heads t)) (i (numbered v),j (numbered v))
      rw [edge v av]
      rcases dv with rfl | rfl <;> simp [incident]
    · change incident (e (G.heads t)) (i (numbered w),j (numbered w))
      rw [edge w aw]
      rcases dw with rfl | rfl <;> simp [incident]

end Levine.Triangle.Price

namespace Levine.Triangle

/-- An independently numbered copy of the same three physical heads
differs by an ordinary permutation. -/
theorem permute_common_heads {n : ℕ} (e f : Fin 3 ↪ Fin n) (common : Set.range e=Set.range f) :
    ∃ p : Equiv.Perm (Fin 3), ∀ i, f i=e (p i) := by
  have h (i : Fin 3) : f i∈Set.range e := common ▸ ⟨i,rfl⟩
  let q (i : Fin 3) := (h i).choose
  have eq (i : Fin 3) : e (q i)=f i := (h i).choose_spec
  have inj : Function.Injective q := fun i j hij => f.injective ((eq i).symm.trans ((congrArg e hij).trans (eq j)))
  exact ⟨Equiv.ofBijective q inj.bijective_of_finite,fun i => (eq i).symm⟩

end Levine.Triangle
