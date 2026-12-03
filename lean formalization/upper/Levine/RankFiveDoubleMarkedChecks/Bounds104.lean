import Levine.RankFiveDoubleMarkedBounds
import Levine.MarkedCutTests

namespace Levine.RankFiveDoubleMarked
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def sample104 : List (Fin (Archive.count 5)) := [⟨1961, by decide⟩, ⟨1962, by decide⟩, ⟨2000, by decide⟩, ⟨2005, by decide⟩, ⟨2009, by decide⟩, ⟨2010, by decide⟩, ⟨2015, by decide⟩, ⟨2017, by decide⟩]
private theorem pass104 : (sample104.all fun k => selected k.val && quickTest k.val) = true := by kernel_check_true

theorem certified104 (k : Fin (Archive.count 5)) (seen : k ∈ sample104) : Checked (Archive.basis 5 k.val) := by
  obtain ⟨yes, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp pass104 k seen)
  exact checked_of_quickTest k MarkedCutTable.all_words yes ok

end Levine.RankFiveDoubleMarked
