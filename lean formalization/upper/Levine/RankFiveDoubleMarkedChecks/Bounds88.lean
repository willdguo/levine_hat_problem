import Levine.RankFiveDoubleMarkedBounds
import Levine.MarkedCutTests

namespace Levine.RankFiveDoubleMarked
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def sample88 : List (Fin (Archive.count 5)) := [⟨1733, by decide⟩, ⟨1736, by decide⟩, ⟨1744, by decide⟩, ⟨1779, by decide⟩, ⟨1790, by decide⟩, ⟨1811, by decide⟩, ⟨1818, by decide⟩, ⟨1821, by decide⟩]
private theorem pass88 : (sample88.all fun k => selected k.val && quickTest k.val) = true := by kernel_check_true

theorem certified88 (k : Fin (Archive.count 5)) (seen : k ∈ sample88) : Checked (Archive.basis 5 k.val) := by
  obtain ⟨yes, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp pass88 k seen)
  exact checked_of_quickTest k MarkedCutTable.all_words yes ok

end Levine.RankFiveDoubleMarked
