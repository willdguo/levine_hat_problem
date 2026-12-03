import Levine.RankFourDoubleMarkedChecks.Bounds0
import Levine.RankFourDoubleMarkedChecks.Bounds8
import Levine.RankFourDoubleMarkedChecks.Bounds16
import Levine.RankFourDoubleMarkedChecks.Bounds24
import Levine.RankFourDoubleMarkedChecks.Bounds32
import Levine.RankFourDoubleMarkedChecks.Bounds40
import Levine.RankFourDoubleMarkedChecks.Bounds48
import Levine.RankFourDoubleMarkedChecks.Bounds56
import Levine.RankFourDoubleMarkedChecks.Bounds64

namespace Levine.RankFourDoubleMarked
open SpaceCensus PhysicalChartRanks

def certifiedRows : List (Fin (Archive.count 4)) := [sample0, sample8, sample16, sample24, sample32, sample40, sample48, sample56, sample64].flatten

theorem count : certifiedRows.length = 65 := by decide +kernel

theorem complete (k : Fin (Archive.count 4)) (used : selected k.val = true) : Checked (Archive.basis 4 k.val) := by
  have contains : ∀ j : Fin (Archive.count 4), selected j.val = true → j ∈ certifiedRows := by decide +kernel
  obtain ⟨xs, allowed, member⟩ := List.mem_flatten.mp (contains k used)
  simp only [List.mem_cons, List.not_mem_nil, or_false] at allowed
  rcases allowed with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact certified0 k member
  · exact certified8 k member
  · exact certified16 k member
  · exact certified24 k member
  · exact certified32 k member
  · exact certified40 k member
  · exact certified48 k member
  · exact certified56 k member
  · exact certified64 k member

end Levine.RankFourDoubleMarked
