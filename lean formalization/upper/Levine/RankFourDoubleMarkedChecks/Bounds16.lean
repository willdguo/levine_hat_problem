import Levine.RankFourDoubleMarkedBounds
import Levine.MarkedCutTests

namespace Levine.RankFourDoubleMarked
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def sample16 : List (Fin (Archive.count 4)) := [⟨1507, by decide⟩, ⟨1532, by decide⟩, ⟨1623, by decide⟩, ⟨1747, by decide⟩, ⟨1845, by decide⟩, ⟨1948, by decide⟩, ⟨2054, by decide⟩, ⟨2061, by decide⟩]
private theorem pass16 : (sample16.all fun k => selected k.val && quickTest k.val) = true := by kernel_check_true

theorem certified16 (k : Fin (Archive.count 4)) (seen : k ∈ sample16) : Checked (Archive.basis 4 k.val) := by
  obtain ⟨yes, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp pass16 k seen)
  exact checked_of_quickTest k MarkedCutTable.all_words yes ok

end Levine.RankFourDoubleMarked
