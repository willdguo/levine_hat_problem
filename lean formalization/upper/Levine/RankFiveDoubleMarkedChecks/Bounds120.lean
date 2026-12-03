import Levine.RankFiveDoubleMarkedBounds
import Levine.MarkedCutTests

namespace Levine.RankFiveDoubleMarked
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def sample120 : List (Fin (Archive.count 5)) := [⟨2439, by decide⟩, ⟨2443, by decide⟩, ⟨2445, by decide⟩, ⟨2447, by decide⟩, ⟨2512, by decide⟩, ⟨2517, by decide⟩, ⟨2549, by decide⟩, ⟨2550, by decide⟩]
private theorem pass120 : (sample120.all fun k => selected k.val && quickTest k.val) = true := by kernel_check_true

theorem certified120 (k : Fin (Archive.count 5)) (seen : k ∈ sample120) : Checked (Archive.basis 5 k.val) := by
  obtain ⟨yes, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp pass120 k seen)
  exact checked_of_quickTest k MarkedCutTable.all_words yes ok

end Levine.RankFiveDoubleMarked
