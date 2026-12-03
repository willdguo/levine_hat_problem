import Levine.RankFiveDoubleMarkedBounds
import Levine.MarkedCutTests

namespace Levine.RankFiveDoubleMarked
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def sample136 : List (Fin (Archive.count 5)) := [⟨2747, by decide⟩, ⟨2749, by decide⟩, ⟨2750, by decide⟩, ⟨2771, by decide⟩, ⟨2813, by decide⟩, ⟨2814, by decide⟩, ⟨2815, by decide⟩, ⟨2821, by decide⟩]
private theorem pass136 : (sample136.all fun k => selected k.val && quickTest k.val) = true := by kernel_check_true

theorem certified136 (k : Fin (Archive.count 5)) (seen : k ∈ sample136) : Checked (Archive.basis 5 k.val) := by
  obtain ⟨yes, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp pass136 k seen)
  exact checked_of_quickTest k MarkedCutTable.all_words yes ok

end Levine.RankFiveDoubleMarked
