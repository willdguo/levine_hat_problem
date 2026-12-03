import Levine.RankFiveDoubleMarkedBounds
import Levine.MarkedCutTests

namespace Levine.RankFiveDoubleMarked
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def sample40 : List (Fin (Archive.count 5)) := [⟨844, by decide⟩, ⟨851, by decide⟩, ⟨854, by decide⟩, ⟨967, by decide⟩, ⟨974, by decide⟩, ⟨980, by decide⟩, ⟨1069, by decide⟩, ⟨1093, by decide⟩]
private theorem pass40 : (sample40.all fun k => selected k.val && quickTest k.val) = true := by kernel_check_true

theorem certified40 (k : Fin (Archive.count 5)) (seen : k ∈ sample40) : Checked (Archive.basis 5 k.val) := by
  obtain ⟨yes, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp pass40 k seen)
  exact checked_of_quickTest k MarkedCutTable.all_words yes ok

end Levine.RankFiveDoubleMarked
