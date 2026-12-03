import Levine.RankFiveDoubleMarkedBounds
import Levine.MarkedCutTests

namespace Levine.RankFiveDoubleMarked
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def sample48 : List (Fin (Archive.count 5)) := [⟨1149, by decide⟩, ⟨1158, by decide⟩, ⟨1159, by decide⟩, ⟨1162, by decide⟩, ⟨1168, by decide⟩, ⟨1176, by decide⟩, ⟨1177, by decide⟩, ⟨1181, by decide⟩]
private theorem pass48 : (sample48.all fun k => selected k.val && quickTest k.val) = true := by kernel_check_true

theorem certified48 (k : Fin (Archive.count 5)) (seen : k ∈ sample48) : Checked (Archive.basis 5 k.val) := by
  obtain ⟨yes, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp pass48 k seen)
  exact checked_of_quickTest k MarkedCutTable.all_words yes ok

end Levine.RankFiveDoubleMarked
