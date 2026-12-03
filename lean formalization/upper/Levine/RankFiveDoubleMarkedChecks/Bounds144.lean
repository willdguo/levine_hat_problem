import Levine.RankFiveDoubleMarkedBounds
import Levine.MarkedCutTests

namespace Levine.RankFiveDoubleMarked
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def sample144 : List (Fin (Archive.count 5)) := [⟨2829, by decide⟩, ⟨2830, by decide⟩, ⟨2903, by decide⟩, ⟨2904, by decide⟩, ⟨2905, by decide⟩, ⟨2909, by decide⟩, ⟨2979, by decide⟩, ⟨3020, by decide⟩]
private theorem pass144 : (sample144.all fun k => selected k.val && quickTest k.val) = true := by kernel_check_true

theorem certified144 (k : Fin (Archive.count 5)) (seen : k ∈ sample144) : Checked (Archive.basis 5 k.val) := by
  obtain ⟨yes, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp pass144 k seen)
  exact checked_of_quickTest k MarkedCutTable.all_words yes ok

end Levine.RankFiveDoubleMarked
