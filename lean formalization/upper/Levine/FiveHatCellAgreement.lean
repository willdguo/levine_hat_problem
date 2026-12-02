import Levine.FiveHatCells
import Levine.FiveHatOldArrows

/-! The compatible charts induce one physical heavier-cell decision
for every output hat, including ties and labels used only on a hidden
subset of a mixed cylinder. -/

namespace Levine.FiveHats.Joint

open FiniteGame Finset
open Distinct (Label)
open scoped BigOperators

def cellCount {H L : Type*} [Fintype H] [DecidableEq L] (d : View) (fresh : Bool)
    (choose : Word 6 → H → L) (l : L) (i : Head) : ℕ :=
  ∑ x : Word 6, ∑ h : H, if d.cell fresh x = some i ∧ choose x h = l then 1 else 0

private theorem base_onto : ∀ (b : Old.Base) (i : Head),
    ∃ w : Six, (Old.base b).cell false (sixCode.symm w) = some i := by decide +kernel

/-- A single permutation gives both the projected frequency and the cell
on every input. -/
theorem aligned_partition (b : Old.Base) (d : View) (fresh : Bool)
    (halign : (Pair.mk (Old.base b) d fresh).Aligned) :
    ∃ e : Head ≃ Head,
      (∀ i, (Old.base b).old (Paired.rawLabel (Old.base b).second i) = d.old (Paired.rawLabel d.second (e i))) ∧
      ∀ x, ((Old.base b).cell false x).map e = d.cell fresh x := by
  obtain ⟨_,e,he⟩ := halign
  refine ⟨e,?_,?_⟩
  · intro i
    obtain ⟨w,hw⟩ := base_onto b i
    obtain ⟨hproj,hcell⟩ := he (sixCode.symm w)
    change ((Old.base b).cell false (sixCode.symm w)).map e = d.cell fresh (sixCode.symm w) at hcell
    change (Old.base b).projected false (sixCode.symm w) = d.projected fresh (sixCode.symm w) at hproj
    have hr : d.cell fresh (sixCode.symm w) = some (e i) := by simpa [hw] using hcell.symm
    simpa only [View.projected, hw, hr, Option.map_some, Option.some.injEq] using hproj
  · exact fun x => (he x).2

/-- Along one common cell permutation every jointly selected physical
input count coincides. This includes exact ties of the two mixed cells. -/
theorem aligned_cell_counts {H L : Type*} [Fintype H] [DecidableEq L]
    (b : Old.Base) (d : View) (fresh : Bool) (choose : Word 6 → H → L)
    (halign : (Pair.mk (Old.base b) d fresh).Aligned) :
    ∃ e : Head ≃ Head,
      (∀ i, (Old.base b).old (Paired.rawLabel (Old.base b).second i) = d.old (Paired.rawLabel d.second (e i))) ∧
      (∀ l i, cellCount (Old.base b) false choose l i = cellCount d fresh choose l (e i)) := by
  obtain ⟨e,keys,he⟩ := aligned_partition b d fresh halign
  refine ⟨e,keys,?_⟩
  intro l i
  unfold cellCount
  apply sum_congr rfl
  intro x _
  have hc := he x
  change ((Old.base b).cell false x).map e = d.cell fresh x at hc
  have hh : (Old.base b).cell false x = some i ↔ d.cell fresh x = some (e i) := by
    rw [← hc]
    cases hj : (Old.base b).cell false x <;> simp [e.injective.eq_iff]
  simp only [← hh]

end Levine.FiveHats.Joint
