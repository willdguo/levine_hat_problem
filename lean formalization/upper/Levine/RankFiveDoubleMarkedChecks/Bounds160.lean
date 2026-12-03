import Levine.RankFiveDoubleMarkedBounds
import Levine.MarkedCutTests

namespace Levine.RankFiveDoubleMarked
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def sample160 : List (Fin (Archive.count 5)) := [⟨3264, by decide⟩, ⟨3285, by decide⟩, ⟨3328, by decide⟩, ⟨3419, by decide⟩, ⟨3434, by decide⟩, ⟨3462, by decide⟩, ⟨3493, by decide⟩, ⟨3529, by decide⟩]
private theorem pass160 : (sample160.all fun k => selected k.val && quickTest k.val) = true := by kernel_check_true

theorem certified160 (k : Fin (Archive.count 5)) (seen : k ∈ sample160) : Checked (Archive.basis 5 k.val) := by
  obtain ⟨yes, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp pass160 k seen)
  exact checked_of_quickTest k MarkedCutTable.all_words yes ok

end Levine.RankFiveDoubleMarked
