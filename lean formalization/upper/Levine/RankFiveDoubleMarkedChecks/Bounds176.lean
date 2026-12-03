import Levine.RankFiveDoubleMarkedBounds
import Levine.MarkedCutTests

namespace Levine.RankFiveDoubleMarked
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def sample176 : List (Fin (Archive.count 5)) := [⟨3738, by decide⟩, ⟨3763, by decide⟩, ⟨3795, by decide⟩, ⟨3808, by decide⟩, ⟨3821, by decide⟩, ⟨3840, by decide⟩, ⟨3858, by decide⟩, ⟨3864, by decide⟩]
private theorem pass176 : (sample176.all fun k => selected k.val && quickTest k.val) = true := by kernel_check_true

theorem certified176 (k : Fin (Archive.count 5)) (seen : k ∈ sample176) : Checked (Archive.basis 5 k.val) := by
  obtain ⟨yes, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp pass176 k seen)
  exact checked_of_quickTest k MarkedCutTable.all_words yes ok

end Levine.RankFiveDoubleMarked
