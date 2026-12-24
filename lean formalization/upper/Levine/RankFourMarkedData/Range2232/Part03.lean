import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p2520 : Holds test 2520 2544 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 2520 24 (by kernel_check_true))
private theorem p2544 : Holds test 2544 2568 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 2544 24 (by kernel_check_true))
private theorem p2568 : Holds test 2568 2592 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 2568 24 (by kernel_check_true))
private theorem p2592 : Holds test 2592 2616 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 2592 24 (by kernel_check_true))

theorem markedFrom2232Part03 : Holds test 2520 2616 :=
  (join (join p2520 p2544) (join p2568 p2592))

end Levine.RankFourMarked
