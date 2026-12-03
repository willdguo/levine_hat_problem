import Levine.RankFiveDoubleMarkedBounds
import Levine.MarkedCutTests

namespace Levine.RankFiveDoubleMarked
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def sample152 : List (Fin (Archive.count 5)) := [⟨3024, by decide⟩, ⟨3058, by decide⟩, ⟨3075, by decide⟩, ⟨3097, by decide⟩, ⟨3111, by decide⟩, ⟨3115, by decide⟩, ⟨3136, by decide⟩, ⟨3186, by decide⟩]
private theorem pass152 : (sample152.all fun k => selected k.val && quickTest k.val) = true := by kernel_check_true

theorem certified152 (k : Fin (Archive.count 5)) (seen : k ∈ sample152) : Checked (Archive.basis 5 k.val) := by
  obtain ⟨yes, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp pass152 k seen)
  exact checked_of_quickTest k MarkedCutTable.all_words yes ok

end Levine.RankFiveDoubleMarked
