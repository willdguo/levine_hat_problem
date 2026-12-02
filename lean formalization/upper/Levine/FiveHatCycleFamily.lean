import Levine.FiveHatDistinctFamily
import Levine.FiveHatOldHats

/-! If any cyclic chart has a distinct old normal, all the high
cyclic charts do. This gives the global upper bound for this entire
physical five-hat family with no decoder or flip-orbit hypotheses. -/

namespace Levine.FiveHats.Joint

open Anchor FiniteGame

/-- All high physical exteriors belong to one of the two cycle records.
A single distinct-normal cycle at the same anchor suffices. Individual
charts may use different graph coordinates and different active hats. -/
theorem upper_of_one_distinct_cycle {n : ℕ} (hn : 0<n) (g : Strategy n)
    (T : Three →ₗ[Bit] Observations n) (hT : Maximizes (halfRange hn g) T)
    (cycles : ∀ y, 16/5 < exterior (halfRange hn g) T y →
      ∃ s, OccursOnChart hn g T y (cycleSignature s))
    (seed : ∃ (y : Observations n) (s : Bool) (C : CycleChart hn g T y s) (a : Fin 5),
      Triangle.oldNormal C.change = distinctNormal s a) : bestValue hn g ≤ 2/5 := by
  obtain ⟨z,t,B,b,distinct⟩ := seed
  apply DistinctBins.upper_of_distinct_cycles hn g T hT
  intro y hy
  obtain ⟨s,o⟩ := cycles y hy
  obtain ⟨C⟩ := CycleChart.of_occurs o
  rcases C.normal_cases hT hy with ⟨a,ha⟩ | ⟨a,ha⟩
  · exact (C.no_mixed_normals B a b ha distinct).elim
  · exact ⟨s,C,a,ha⟩

end Levine.FiveHats.Joint
