import Levine.RankFiveDoubleMarkedBounds
import Levine.MarkedCutTests

namespace Levine.RankFiveDoubleMarked
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def sample32 : List (Fin (Archive.count 5)) := [⟨709, by decide⟩, ⟨735, by decide⟩, ⟨771, by decide⟩, ⟨793, by decide⟩, ⟨795, by decide⟩, ⟨804, by decide⟩, ⟨810, by decide⟩, ⟨843, by decide⟩]
private theorem pass32 : (sample32.all fun k => selected k.val && quickTest k.val) = true := by kernel_check_true

theorem certified32 (k : Fin (Archive.count 5)) (seen : k ∈ sample32) : Checked (Archive.basis 5 k.val) := by
  obtain ⟨yes, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp pass32 k seen)
  exact checked_of_quickTest k MarkedCutTable.all_words yes ok

end Levine.RankFiveDoubleMarked
