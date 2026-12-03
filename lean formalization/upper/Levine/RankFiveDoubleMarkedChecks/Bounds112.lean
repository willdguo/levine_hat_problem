import Levine.RankFiveDoubleMarkedBounds
import Levine.MarkedCutTests

namespace Levine.RankFiveDoubleMarked
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def sample112 : List (Fin (Archive.count 5)) := [⟨2038, by decide⟩, ⟨2081, by decide⟩, ⟨2228, by decide⟩, ⟨2261, by decide⟩, ⟨2286, by decide⟩, ⟨2320, by decide⟩, ⟨2321, by decide⟩, ⟨2353, by decide⟩]
private theorem pass112 : (sample112.all fun k => selected k.val && quickTest k.val) = true := by kernel_check_true

theorem certified112 (k : Fin (Archive.count 5)) (seen : k ∈ sample112) : Checked (Archive.basis 5 k.val) := by
  obtain ⟨yes, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp pass112 k seen)
  exact checked_of_quickTest k MarkedCutTable.all_words yes ok

end Levine.RankFiveDoubleMarked
