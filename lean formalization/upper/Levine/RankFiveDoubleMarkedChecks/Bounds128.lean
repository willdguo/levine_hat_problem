import Levine.RankFiveDoubleMarkedBounds
import Levine.MarkedCutTests

namespace Levine.RankFiveDoubleMarked
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def sample128 : List (Fin (Archive.count 5)) := [⟨2602, by decide⟩, ⟨2641, by decide⟩, ⟨2678, by decide⟩, ⟨2700, by decide⟩, ⟨2704, by decide⟩, ⟨2708, by decide⟩, ⟨2735, by decide⟩, ⟨2742, by decide⟩]
private theorem pass128 : (sample128.all fun k => selected k.val && quickTest k.val) = true := by kernel_check_true

theorem certified128 (k : Fin (Archive.count 5)) (seen : k ∈ sample128) : Checked (Archive.basis 5 k.val) := by
  obtain ⟨yes, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp pass128 k seen)
  exact checked_of_quickTest k MarkedCutTable.all_words yes ok

end Levine.RankFiveDoubleMarked
