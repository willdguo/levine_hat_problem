import Levine.RankFiveDoubleMarkedBounds
import Levine.MarkedCutTests

namespace Levine.RankFiveDoubleMarked
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def sample96 : List (Fin (Archive.count 5)) := [⟨1863, by decide⟩, ⟨1866, by decide⟩, ⟨1877, by decide⟩, ⟨1886, by decide⟩, ⟨1890, by decide⟩, ⟨1896, by decide⟩, ⟨1904, by decide⟩, ⟨1909, by decide⟩]
private theorem pass96 : (sample96.all fun k => selected k.val && quickTest k.val) = true := by kernel_check_true

theorem certified96 (k : Fin (Archive.count 5)) (seen : k ∈ sample96) : Checked (Archive.basis 5 k.val) := by
  obtain ⟨yes, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp pass96 k seen)
  exact checked_of_quickTest k MarkedCutTable.all_words yes ok

end Levine.RankFiveDoubleMarked
