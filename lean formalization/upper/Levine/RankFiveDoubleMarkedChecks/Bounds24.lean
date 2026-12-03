import Levine.RankFiveDoubleMarkedBounds
import Levine.MarkedCutTests

namespace Levine.RankFiveDoubleMarked
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def sample24 : List (Fin (Archive.count 5)) := [⟨516, by decide⟩, ⟨523, by decide⟩, ⟨525, by decide⟩, ⟨526, by decide⟩, ⟨528, by decide⟩, ⟨566, by decide⟩, ⟨579, by decide⟩, ⟨580, by decide⟩]
private theorem pass24 : (sample24.all fun k => selected k.val && quickTest k.val) = true := by kernel_check_true

theorem certified24 (k : Fin (Archive.count 5)) (seen : k ∈ sample24) : Checked (Archive.basis 5 k.val) := by
  obtain ⟨yes, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp pass24 k seen)
  exact checked_of_quickTest k MarkedCutTable.all_words yes ok

end Levine.RankFiveDoubleMarked
