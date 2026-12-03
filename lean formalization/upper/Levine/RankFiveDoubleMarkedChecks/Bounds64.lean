import Levine.RankFiveDoubleMarkedBounds
import Levine.MarkedCutTests

namespace Levine.RankFiveDoubleMarked
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def sample64 : List (Fin (Archive.count 5)) := [⟨1355, by decide⟩, ⟨1362, by decide⟩, ⟨1363, by decide⟩, ⟨1365, by decide⟩, ⟨1366, by decide⟩, ⟨1374, by decide⟩, ⟨1385, by decide⟩, ⟨1459, by decide⟩]
private theorem pass64 : (sample64.all fun k => selected k.val && quickTest k.val) = true := by kernel_check_true

theorem certified64 (k : Fin (Archive.count 5)) (seen : k ∈ sample64) : Checked (Archive.basis 5 k.val) := by
  obtain ⟨yes, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp pass64 k seen)
  exact checked_of_quickTest k MarkedCutTable.all_words yes ok

end Levine.RankFiveDoubleMarked
