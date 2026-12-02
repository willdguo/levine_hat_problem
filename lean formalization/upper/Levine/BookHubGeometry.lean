import Levine.BookAlignedAxes

/-! The old edges identify the hubs in all three book axes. The test uses
distinct neighbors when the edge between the hubs is old and counts
incident edges in the two remaining cases. -/

namespace Levine.Books

open Anchor CutSpace GraphRelabel Terminal AnchorDegrees QuotientBridge Finset
open scoped Classical

namespace Hub

private def incident {I} [DecidableEq I] (x : I) (e : I×I) : Bool := x==e.1 || x==e.2

private def other {I} [DecidableEq I] (x : I) (e : I×I) : I := if x=e.1 then e.2 else e.1

def uses {V I} [Fintype V] [DecidableEq I] (on : V → Bool) (edges : V → I×I) (x : I) : Finset V :=
  univ.filter fun v => on v && incident x (edges v)

def neighbors {V I} [Fintype V] [DecidableEq I] (on : V → Bool) (edges : V → I×I) (x : I) : Finset I :=
  (uses on edges x).image fun v => other x (edges v)

def size {V I} [Fintype V] [DecidableEq I] (distinct : Bool) (on : V → Bool) (edges : V → I×I) (x : I) : ℕ :=
  if distinct then (neighbors on edges x).card else (uses on edges x).card

private theorem incident_swap {I} [DecidableEq I] (x : I) (e : I×I) :
    incident x e.swap=incident x e := Bool.or_comm _ _

private theorem other_swap {I} [DecidableEq I] {x : I} {e : I×I} (touch : incident x e=true) :
    other x e.swap=other x e := by
  rcases e with ⟨i,j⟩
  simp only [incident,Bool.or_eq_true,beq_iff_eq] at touch
  by_cases h : i=j
  · subst j
    simp [other]
  · rcases touch with hx|hx <;> simp [other,h,Ne.symm h,hx]

theorem place {V I J} [Fintype V] [DecidableEq I] [DecidableEq J] (e : I ↪ J)
    (d : Bool) (on : V → Bool) (edges : V → I×I) (x : I) :
    size d on (fun v => ((e (edges v).1),(e (edges v).2))) (e x)=size d on edges x := by
  let lifted := fun v => (e (edges v).1,e (edges v).2)
  have same : uses on lifted (e x)=uses on edges x := by
    ext v
    simp [uses,incident,lifted]
  have adj : neighbors on lifted (e x)=(neighbors on edges x).map e := by
    unfold neighbors
    rw [same,map_eq_image,image_image]
    apply image_congr
    intro v _
    by_cases hx : x=(edges v).1 <;> simp [other,lifted,Function.comp_apply,hx]
  cases d <;> simp only [size,Bool.false_eq_true,if_false,if_true,same,adj,card_map,lifted] at * <;>
    first | exact congrArg Finset.card same | exact (congrArg Finset.card adj).trans (card_map _)

theorem transport {V W I} [Fintype V] [Fintype W] [DecidableEq I] (p : V ≃ W) (d : Bool)
    (on : V → Bool) (on' : W → Bool) (edges : V → I×I) (edges' : W → I×I)
    (ho : ∀ v, on v=on' (p v)) (he : ∀ v, on v=true → edges v=edges' (p v) ∨ edges v=(edges' (p v)).swap)
    (x : I) : size d on edges x=size d on' edges' x := by
  have iff (v : V) : v∈uses on edges x ↔ p v∈uses on' edges' x := by
    simp only [uses,mem_filter,mem_univ,true_and,Bool.and_eq_true,←ho]
    by_cases h : on v=true
    · rcases he v h with eq|eq <;> simp [h,eq,incident_swap]
    · simp [h]
  have setEq : (uses on edges x).map p.toEmbedding=uses on' edges' x := by
    ext w
    obtain ⟨v,rfl⟩ := p.surjective w
    simpa only [mem_map_equiv,Equiv.symm_apply_apply] using iff v
  have adj : neighbors on edges x=neighbors on' edges' x := by
    unfold neighbors
    rw [←setEq,map_eq_image,image_image]
    apply image_congr
    intro v hv
    have both := (mem_filter.mp hv).2
    rw [Bool.and_eq_true] at both
    obtain ⟨old,touch⟩ := both
    rcases he v old with h|h
    · simp [Function.comp_def,h]
    · rw [h,incident_swap] at touch
      simpa [Function.comp_def,h] using other_swap touch
  cases d
  · change (uses on edges x).card=(uses on' edges' x).card
    rw [←setEq,card_map]
  · exact congrArg Finset.card adj

end Hub

def distinctNeighbors (s : Slot) : Bool := (axes s).normal==1

def hubSize (k : Kind) (s : Slot) (x : Fin (OldProfile.coreScreen (core k)).size) :=
  Hub.size (distinctNeighbors s) (on s) (OldProfile.coreScreen (core k)).edge x

set_option maxRecDepth 16384 in
set_option maxHeartbeats 2500000 in
theorem hub_ends : ∀ (k : Kind) (s v : Slot), on s v=true →
    let e := (OldProfile.coreScreen (core k)).edge v
    2<hubSize k s e.1 ∧ (2<hubSize k s e.2 ↔ v=5) := by decide +kernel

end Levine.Books
