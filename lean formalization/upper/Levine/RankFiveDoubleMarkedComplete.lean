import Levine.RankFiveDoubleMarkedChecks.Bounds0
import Levine.RankFiveDoubleMarkedChecks.Bounds8
import Levine.RankFiveDoubleMarkedChecks.Bounds16
import Levine.RankFiveDoubleMarkedChecks.Bounds24
import Levine.RankFiveDoubleMarkedChecks.Bounds32
import Levine.RankFiveDoubleMarkedChecks.Bounds40
import Levine.RankFiveDoubleMarkedChecks.Bounds48
import Levine.RankFiveDoubleMarkedChecks.Bounds56
import Levine.RankFiveDoubleMarkedChecks.Bounds64
import Levine.RankFiveDoubleMarkedChecks.Bounds72
import Levine.RankFiveDoubleMarkedChecks.Bounds80
import Levine.RankFiveDoubleMarkedChecks.Bounds88
import Levine.RankFiveDoubleMarkedChecks.Bounds96
import Levine.RankFiveDoubleMarkedChecks.Bounds104
import Levine.RankFiveDoubleMarkedChecks.Bounds112
import Levine.RankFiveDoubleMarkedChecks.Bounds120
import Levine.RankFiveDoubleMarkedChecks.Bounds128
import Levine.RankFiveDoubleMarkedChecks.Bounds136
import Levine.RankFiveDoubleMarkedChecks.Bounds144
import Levine.RankFiveDoubleMarkedChecks.Bounds152
import Levine.RankFiveDoubleMarkedChecks.Bounds160
import Levine.RankFiveDoubleMarkedChecks.Bounds168
import Levine.RankFiveDoubleMarkedChecks.Bounds176
import Levine.RankFiveDoubleMarkedChecks.Bounds184

namespace Levine.RankFiveDoubleMarked
open SpaceCensus PhysicalChartRanks

def certifiedRows : List (Fin (Archive.count 5)) := [sample0, sample8, sample16, sample24, sample32, sample40, sample48, sample56, sample64, sample72, sample80, sample88, sample96, sample104, sample112, sample120, sample128, sample136, sample144, sample152, sample160, sample168, sample176, sample184].flatten

theorem count : certifiedRows.length = 192 := by decide +kernel

theorem complete (k : Fin (Archive.count 5)) (used : selected k.val = true) : Checked (Archive.basis 5 k.val) := by
  have contains : ∀ j : Fin (Archive.count 5), selected j.val = true → j ∈ certifiedRows := by decide +kernel
  obtain ⟨xs, allowed, member⟩ := List.mem_flatten.mp (contains k used)
  simp only [List.mem_cons, List.not_mem_nil, or_false] at allowed
  rcases allowed with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact certified0 k member
  · exact certified8 k member
  · exact certified16 k member
  · exact certified24 k member
  · exact certified32 k member
  · exact certified40 k member
  · exact certified48 k member
  · exact certified56 k member
  · exact certified64 k member
  · exact certified72 k member
  · exact certified80 k member
  · exact certified88 k member
  · exact certified96 k member
  · exact certified104 k member
  · exact certified112 k member
  · exact certified120 k member
  · exact certified128 k member
  · exact certified136 k member
  · exact certified144 k member
  · exact certified152 k member
  · exact certified160 k member
  · exact certified168 k member
  · exact certified176 k member
  · exact certified184 k member

end Levine.RankFiveDoubleMarked
