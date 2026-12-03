import Levine.RankFiveDoubleMarkedBounds
import Levine.MarkedCutTests

namespace Levine.RankFiveDoubleMarked
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def sample80 : List (Fin (Archive.count 5)) := [⟨1566, by decide⟩, ⟨1567, by decide⟩, ⟨1631, by decide⟩, ⟨1663, by decide⟩, ⟨1681, by decide⟩, ⟨1689, by decide⟩, ⟨1725, by decide⟩, ⟨1731, by decide⟩]
private theorem pass80 : (sample80.all fun k => selected k.val && quickTest k.val) = true := by kernel_check_true

theorem certified80 (k : Fin (Archive.count 5)) (seen : k ∈ sample80) : Checked (Archive.basis 5 k.val) := by
  obtain ⟨yes, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp pass80 k seen)
  exact checked_of_quickTest k MarkedCutTable.all_words yes ok

end Levine.RankFiveDoubleMarked
