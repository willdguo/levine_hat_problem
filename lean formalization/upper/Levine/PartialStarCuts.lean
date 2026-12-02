import Levine.StarCutCompletions

/-! Once both endpoints of an edge have been chosen, every unchosen
vertex has zero in that coordinate of its star. Consequently the
chosen stars and the cuts that vanish on the closed edges generate
the entire cut space. This applies at any stage of the graph search. -/

namespace Levine.PartialStarCuts

open Anchor CutSpace QuotientBridge GraphReduction RankSeven StarCutCompletions
open scoped Classical

def vanish (closed : Set Point) : Cuts where
  carrier := {c | ∀ v∈closed, c v=0}
  zero_mem' := by intro _ _; rfl
  add_mem' := by intro a b ha hb v hv; change a v+b v=0; rw [ha v hv,hb v hv,add_zero]
  smul_mem' := by intro t c hc v hv; change t • c v=0; rw [hc v hv,smul_zero]

def selected {n : ℕ} (i j : Point → Fin n) (hats : Set (Fin n)) : Cuts :=
  Submodule.span Bit (star i j '' hats)

theorem selected_le {n : ℕ} (i j : Point → Fin n) (hats : Set (Fin n)) :
    selected i j hats ≤ LinearMap.range (cutMap i j) := by
  apply Submodule.span_le.mpr
  rintro _ ⟨a,_,rfl⟩
  exact LinearMap.mem_range_self _ _

theorem generate {n : ℕ} (i j : Point → Fin n) (hats : Set (Fin n)) (closed : Set Point)
    (ends : ∀ v∈closed, i v∈hats ∧ j v∈hats) :
    let S := LinearMap.range (cutMap i j)
    S=selected i j hats ⊔ (S ⊓ vanish closed) := by
  let S := LinearMap.range (cutMap i j)
  change S=selected i j hats ⊔ (S ⊓ vanish closed)
  apply le_antisymm _ (sup_le (selected_le i j hats) inf_le_left)
  change LinearMap.range (cutMap i j)≤_
  conv_lhs => rw [range_vertices]
  apply Submodule.span_le.mpr
  rintro _ ⟨a,rfl⟩
  by_cases chosen : a∈hats
  · apply (le_sup_left : selected i j hats ≤ selected i j hats ⊔ (S ⊓ vanish closed))
    exact Submodule.subset_span ⟨a,chosen,rfl⟩
  · apply (le_sup_right : S ⊓ vanish closed ≤ selected i j hats ⊔ (S ⊓ vanish closed))
    refine ⟨LinearMap.mem_range_self _ _,?_⟩
    intro v hv
    have hi : a≠i v := fun eq => chosen (eq ▸ (ends v hv).1)
    have hj : a≠j v := fun eq => chosen (eq ▸ (ends v hv).2)
    simp [star_value,hi,hj]

/-- An ambient bound yields a smaller space in which to search for the
remaining generators. The actual intersection is one of its subspaces. -/
theorem interval {n : ℕ} (i j : Point → Fin n) (hats : Set (Fin n)) (closed : Set Point)
    (ends : ∀ v∈closed, i v∈hats ∧ j v∈hats) (E : Cuts) (inside : LinearMap.range (cutMap i j)≤E) :
    ∃ K : Cuts, K≤E ⊓ vanish closed ∧ LinearMap.range (cutMap i j)=selected i j hats ⊔ K :=
  ⟨_,inf_le_inf_right _ inside,generate i j hats closed ends⟩

end Levine.PartialStarCuts
