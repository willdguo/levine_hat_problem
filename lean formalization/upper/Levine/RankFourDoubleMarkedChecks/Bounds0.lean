import Levine.RankFourDoubleMarkedBounds
import Levine.MarkedCutTests

namespace Levine.RankFourDoubleMarked
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def sample0 : List (Fin (Archive.count 4)) := [⟨247, by decide⟩, ⟨298, by decide⟩, ⟨489, by decide⟩, ⟨502, by decide⟩, ⟨805, by decide⟩, ⟨882, by decide⟩, ⟨919, by decide⟩, ⟨920, by decide⟩]
private theorem pass0 : (sample0.all fun k => selected k.val && quickTest k.val) = true := by kernel_check_true

theorem certified0 (k : Fin (Archive.count 4)) (seen : k ∈ sample0) : Checked (Archive.basis 4 k.val) := by
  obtain ⟨yes, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp pass0 k seen)
  exact checked_of_quickTest k MarkedCutTable.all_words yes ok

end Levine.RankFourDoubleMarked
