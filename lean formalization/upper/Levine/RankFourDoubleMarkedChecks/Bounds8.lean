import Levine.RankFourDoubleMarkedBounds
import Levine.MarkedCutTests

namespace Levine.RankFourDoubleMarked
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def sample8 : List (Fin (Archive.count 4)) := [⟨921, by decide⟩, ⟨968, by decide⟩, ⟨983, by decide⟩, ⟨1024, by decide⟩, ⟨1355, by decide⟩, ⟨1419, by decide⟩, ⟨1466, by decide⟩, ⟨1469, by decide⟩]
private theorem pass8 : (sample8.all fun k => selected k.val && quickTest k.val) = true := by kernel_check_true

theorem certified8 (k : Fin (Archive.count 4)) (seen : k ∈ sample8) : Checked (Archive.basis 4 k.val) := by
  obtain ⟨yes, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp pass8 k seen)
  exact checked_of_quickTest k MarkedCutTable.all_words yes ok

end Levine.RankFourDoubleMarked
