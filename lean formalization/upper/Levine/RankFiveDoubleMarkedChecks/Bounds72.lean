import Levine.RankFiveDoubleMarkedBounds
import Levine.MarkedCutTests

namespace Levine.RankFiveDoubleMarked
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def sample72 : List (Fin (Archive.count 5)) := [⟨1501, by decide⟩, ⟨1502, by decide⟩, ⟨1503, by decide⟩, ⟨1508, by decide⟩, ⟨1513, by decide⟩, ⟨1522, by decide⟩, ⟨1524, by decide⟩, ⟨1561, by decide⟩]
private theorem pass72 : (sample72.all fun k => selected k.val && quickTest k.val) = true := by kernel_check_true

theorem certified72 (k : Fin (Archive.count 5)) (seen : k ∈ sample72) : Checked (Archive.basis 5 k.val) := by
  obtain ⟨yes, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp pass72 k seen)
  exact checked_of_quickTest k MarkedCutTable.all_words yes ok

end Levine.RankFiveDoubleMarked
