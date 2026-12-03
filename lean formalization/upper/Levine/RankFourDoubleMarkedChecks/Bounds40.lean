import Levine.RankFourDoubleMarkedBounds
import Levine.MarkedCutTests

namespace Levine.RankFourDoubleMarked
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def sample40 : List (Fin (Archive.count 4)) := [⟨2887, by decide⟩, ⟨2959, by decide⟩, ⟨3189, by decide⟩, ⟨3313, by decide⟩, ⟨3337, by decide⟩, ⟨3466, by decide⟩, ⟨3468, by decide⟩, ⟨3488, by decide⟩]
private theorem pass40 : (sample40.all fun k => selected k.val && quickTest k.val) = true := by kernel_check_true

theorem certified40 (k : Fin (Archive.count 4)) (seen : k ∈ sample40) : Checked (Archive.basis 4 k.val) := by
  obtain ⟨yes, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp pass40 k seen)
  exact checked_of_quickTest k MarkedCutTable.all_words yes ok

end Levine.RankFourDoubleMarked
