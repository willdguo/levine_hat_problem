import Levine.RankFiveDoubleMarkedBounds
import Levine.MarkedCutTests

namespace Levine.RankFiveDoubleMarked
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def sample8 : List (Fin (Archive.count 5)) := [⟨258, by decide⟩, ⟨263, by decide⟩, ⟨265, by decide⟩, ⟨273, by decide⟩, ⟨291, by decide⟩, ⟨294, by decide⟩, ⟨296, by decide⟩, ⟨297, by decide⟩]
private theorem pass8 : (sample8.all fun k => selected k.val && quickTest k.val) = true := by kernel_check_true

theorem certified8 (k : Fin (Archive.count 5)) (seen : k ∈ sample8) : Checked (Archive.basis 5 k.val) := by
  obtain ⟨yes, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp pass8 k seen)
  exact checked_of_quickTest k MarkedCutTable.all_words yes ok

end Levine.RankFiveDoubleMarked
