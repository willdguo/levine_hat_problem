import Levine.RankFourDoubleMarkedBounds
import Levine.MarkedCutTests

namespace Levine.RankFourDoubleMarked
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def sample48 : List (Fin (Archive.count 4)) := [⟨3490, by decide⟩, ⟨3513, by decide⟩, ⟨3579, by decide⟩, ⟨3627, by decide⟩, ⟨4076, by decide⟩, ⟨4079, by decide⟩, ⟨4096, by decide⟩, ⟨4111, by decide⟩]
private theorem pass48 : (sample48.all fun k => selected k.val && quickTest k.val) = true := by kernel_check_true

theorem certified48 (k : Fin (Archive.count 4)) (seen : k ∈ sample48) : Checked (Archive.basis 4 k.val) := by
  obtain ⟨yes, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp pass48 k seen)
  exact checked_of_quickTest k MarkedCutTable.all_words yes ok

end Levine.RankFourDoubleMarked
