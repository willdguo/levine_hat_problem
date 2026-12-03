import Levine.RankFourDoubleMarkedBounds
import Levine.MarkedCutTests

namespace Levine.RankFourDoubleMarked
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def sample56 : List (Fin (Archive.count 4)) := [⟨4160, by decide⟩, ⟨4914, by decide⟩, ⟨5024, by decide⟩, ⟨5091, by decide⟩, ⟨5117, by decide⟩, ⟨5188, by decide⟩, ⟨5396, by decide⟩, ⟨5650, by decide⟩]
private theorem pass56 : (sample56.all fun k => selected k.val && quickTest k.val) = true := by kernel_check_true

theorem certified56 (k : Fin (Archive.count 4)) (seen : k ∈ sample56) : Checked (Archive.basis 4 k.val) := by
  obtain ⟨yes, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp pass56 k seen)
  exact checked_of_quickTest k MarkedCutTable.all_words yes ok

end Levine.RankFourDoubleMarked
