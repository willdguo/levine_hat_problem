import Levine.RankFiveDoubleMarkedBounds
import Levine.MarkedCutTests

namespace Levine.RankFiveDoubleMarked
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def sample0 : List (Fin (Archive.count 5)) := [⟨37, by decide⟩, ⟨61, by decide⟩, ⟨68, by decide⟩, ⟨145, by decide⟩, ⟨150, by decide⟩, ⟨166, by decide⟩, ⟨189, by decide⟩, ⟨249, by decide⟩]
private theorem pass0 : (sample0.all fun k => selected k.val && quickTest k.val) = true := by kernel_check_true

theorem certified0 (k : Fin (Archive.count 5)) (seen : k ∈ sample0) : Checked (Archive.basis 5 k.val) := by
  obtain ⟨yes, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp pass0 k seen)
  exact checked_of_quickTest k MarkedCutTable.all_words yes ok

end Levine.RankFiveDoubleMarked
