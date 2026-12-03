import Levine.RankFourDoubleMarkedBounds
import Levine.MarkedCutTests

namespace Levine.RankFourDoubleMarked
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def sample24 : List (Fin (Archive.count 4)) := [⟨2063, by decide⟩, ⟨2310, by decide⟩, ⟨2379, by decide⟩, ⟨2380, by decide⟩, ⟨2384, by decide⟩, ⟨2477, by decide⟩, ⟨2503, by decide⟩, ⟨2509, by decide⟩]
private theorem pass24 : (sample24.all fun k => selected k.val && quickTest k.val) = true := by kernel_check_true

theorem certified24 (k : Fin (Archive.count 4)) (seen : k ∈ sample24) : Checked (Archive.basis 4 k.val) := by
  obtain ⟨yes, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp pass24 k seen)
  exact checked_of_quickTest k MarkedCutTable.all_words yes ok

end Levine.RankFourDoubleMarked
