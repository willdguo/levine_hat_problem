import Levine.RankFiveDoubleMarkedBounds
import Levine.MarkedCutTests

namespace Levine.RankFiveDoubleMarked
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def sample16 : List (Fin (Archive.count 5)) := [⟨308, by decide⟩, ⟨337, by decide⟩, ⟨358, by decide⟩, ⟨368, by decide⟩, ⟨369, by decide⟩, ⟨442, by decide⟩, ⟨471, by decide⟩, ⟨508, by decide⟩]
private theorem pass16 : (sample16.all fun k => selected k.val && quickTest k.val) = true := by kernel_check_true

theorem certified16 (k : Fin (Archive.count 5)) (seen : k ∈ sample16) : Checked (Archive.basis 5 k.val) := by
  obtain ⟨yes, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp pass16 k seen)
  exact checked_of_quickTest k MarkedCutTable.all_words yes ok

end Levine.RankFiveDoubleMarked
