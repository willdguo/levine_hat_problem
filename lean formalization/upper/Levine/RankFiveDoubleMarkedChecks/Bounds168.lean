import Levine.RankFiveDoubleMarkedBounds
import Levine.MarkedCutTests

namespace Levine.RankFiveDoubleMarked
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def sample168 : List (Fin (Archive.count 5)) := [⟨3531, by decide⟩, ⟨3533, by decide⟩, ⟨3574, by decide⟩, ⟨3587, by decide⟩, ⟨3595, by decide⟩, ⟨3666, by decide⟩, ⟨3733, by decide⟩, ⟨3736, by decide⟩]
private theorem pass168 : (sample168.all fun k => selected k.val && quickTest k.val) = true := by kernel_check_true

theorem certified168 (k : Fin (Archive.count 5)) (seen : k ∈ sample168) : Checked (Archive.basis 5 k.val) := by
  obtain ⟨yes, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp pass168 k seen)
  exact checked_of_quickTest k MarkedCutTable.all_words yes ok

end Levine.RankFiveDoubleMarked
