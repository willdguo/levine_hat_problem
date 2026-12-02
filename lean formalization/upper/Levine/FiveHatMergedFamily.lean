import Levine.FiveHatMergedPair
import Levine.FiveHatMergedRouting
import Levine.FiveHatCycleFamily

/-! A single fair-flip subgroup controls every high physical occurrence
of either of the first two cycle graphs, including mixed occurrences
whose five-bin presentations and outside hats vary by seed. -/

namespace Levine.FiveHats.Joint

open Anchor FiniteGame
open scoped Classical

private theorem base_for : ∀ (s : Bool) (a : Fin 5),
    ∃ b : Old.Base, Old.chart b = s ∧ Old.anchor b = a := by decide

variable {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}

theorem upper_of_merged_cycles (hT : Maximizes (halfRange hn g) T)
    (cycles : ∀ y, 16/5 < exterior (halfRange hn g) T y →
      ∃ (s : Bool) (C : CycleChart hn g T y s) (a : Fin 5), Triangle.oldNormal C.change = Paired.mergedNormal a) :
    bestValue hn g ≤ 2/5 := by
  by_cases present : ∃ y, 16/5 < exterior (halfRange hn g) T y
  · obtain ⟨z,hz⟩ := present
    obtain ⟨s,A,i,hnA⟩ := cycles z hz
    obtain ⟨b,rfl,rfl⟩ := base_for s i
    apply Flips.physical_upper_of_oriented_slices (O := Fin 4) hn g T (MergedBins.partition A (Old.anchor b))
    intro y hy
    obtain ⟨t,B,j,hnB⟩ := cycles y hy
    obtain ⟨a,rfl,rfl⟩ := base_for t j
    obtain ⟨h⟩ := agreement_of_merged_charts b a A B hnA hnB hT hz hy
    exact MergedBins.slices B (Old.anchor b) (Old.anchor a) hnA hnB h hT hy
  · apply Flips.physical_upper_of_oriented_slices (O := Fin 4) hn g T (fun _ => (Sum.inr () : MergedBins.Bin))
    exact fun y hy => (present ⟨y,hy⟩).elim

/-- If every high physical exterior has one of the two registered
cycle records, the true best-response correlation is at most 2/5.
The statement imposes no restriction on either selector, the old
normal, the number of hats, or the joint distribution of its
decodings at two different observations. -/
theorem upper_of_two_cycles (hT : Maximizes (halfRange hn g) T)
    (cycles : ∀ y, 16/5 < exterior (halfRange hn g) T y →
      ∃ s, OccursOnChart hn g T y (cycleSignature s)) :
    bestValue hn g ≤ 2/5 := by
  by_cases seed : ∃ (y : Observations n) (s : Bool) (C : CycleChart hn g T y s) (a : Fin 5),
      Triangle.oldNormal C.change = distinctNormal s a
  · exact upper_of_one_distinct_cycle hn g T hT cycles seed
  · apply upper_of_merged_cycles hT
    intro y hy
    obtain ⟨s,occurs⟩ := cycles y hy
    obtain ⟨C⟩ := CycleChart.of_occurs occurs
    rcases C.normal_cases hT hy with ⟨a,h⟩|⟨a,h⟩
    · exact ⟨s,C,a,h⟩
    · exact (seed ⟨y,s,C,a,h⟩).elim

end Levine.FiveHats.Joint
