import Levine.RankFiveDoubleMarkedBounds
import Levine.MarkedCutTests

namespace Levine.RankFiveDoubleMarked
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def sample56 : List (Fin (Archive.count 5)) := [⟨1182, by decide⟩, ⟨1186, by decide⟩, ⟨1192, by decide⟩, ⟨1302, by decide⟩, ⟨1303, by decide⟩, ⟨1319, by decide⟩, ⟨1340, by decide⟩, ⟨1353, by decide⟩]
private theorem pass56 : (sample56.all fun k => selected k.val && quickTest k.val) = true := by kernel_check_true

theorem certified56 (k : Fin (Archive.count 5)) (seen : k ∈ sample56) : Checked (Archive.basis 5 k.val) := by
  obtain ⟨yes, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp pass56 k seen)
  exact checked_of_quickTest k MarkedCutTable.all_words yes ok

end Levine.RankFiveDoubleMarked
