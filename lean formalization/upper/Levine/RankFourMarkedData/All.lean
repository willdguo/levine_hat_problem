import Levine.RankFourMarkedData.Range0
import Levine.RankFourMarkedData.Range744
import Levine.RankFourMarkedData.Range1488
import Levine.RankFourMarkedData.Range2232
import Levine.RankFourMarkedData.Range2976
import Levine.RankFourMarkedData.Range3720
import Levine.RankFourMarkedData.Range4464
import Levine.RankFourMarkedData.Range5208

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem all_rows : Holds test 0 (Archive.count 4) :=
  (join (join (join markedFrom0 markedFrom744) (join markedFrom1488 markedFrom2232)) (join (join markedFrom2976 markedFrom3720) (join markedFrom4464 markedFrom5208)))

theorem count : ((List.range (Archive.count 4)).filter selected).length = 413 := by decide +kernel

theorem checked (k : Fin (Archive.count 4)) (yes : selected k.val=true) : Checked (Archive.basis 4 k.val) :=
  checked_of_test MarkedCutTable.all_words k yes (all_rows k.val (Nat.zero_le _) k.isLt)

end Levine.RankFourMarked
