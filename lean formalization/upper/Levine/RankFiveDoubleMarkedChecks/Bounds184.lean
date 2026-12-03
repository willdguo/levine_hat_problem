import Levine.RankFiveDoubleMarkedBounds
import Levine.MarkedCutTests

namespace Levine.RankFiveDoubleMarked
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def sample184 : List (Fin (Archive.count 5)) := [⟨3866, by decide⟩, ⟨3871, by decide⟩, ⟨3883, by decide⟩, ⟨3966, by decide⟩, ⟨3980, by decide⟩, ⟨4003, by decide⟩, ⟨4020, by decide⟩, ⟨4042, by decide⟩]
private theorem pass184 : (sample184.all fun k => selected k.val && quickTest k.val) = true := by kernel_check_true

theorem certified184 (k : Fin (Archive.count 5)) (seen : k ∈ sample184) : Checked (Archive.basis 5 k.val) := by
  obtain ⟨yes, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp pass184 k seen)
  exact checked_of_quickTest k MarkedCutTable.all_words yes ok

end Levine.RankFiveDoubleMarked
