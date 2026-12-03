import Levine.RankFourDoubleMarkedBounds
import Levine.MarkedCutTests

namespace Levine.RankFourDoubleMarked
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def sample32 : List (Fin (Archive.count 4)) := [⟨2623, by decide⟩, ⟨2639, by decide⟩, ⟨2668, by decide⟩, ⟨2708, by decide⟩, ⟨2754, by decide⟩, ⟨2834, by decide⟩, ⟨2865, by decide⟩, ⟨2869, by decide⟩]
private theorem pass32 : (sample32.all fun k => selected k.val && quickTest k.val) = true := by kernel_check_true

theorem certified32 (k : Fin (Archive.count 4)) (seen : k ∈ sample32) : Checked (Archive.basis 4 k.val) := by
  obtain ⟨yes, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp pass32 k seen)
  exact checked_of_quickTest k MarkedCutTable.all_words yes ok

end Levine.RankFourDoubleMarked
