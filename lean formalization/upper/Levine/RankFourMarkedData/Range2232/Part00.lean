import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p2232 : Holds test 2232 2256 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 2232 24 (by kernel_check_true))
private theorem p2256 : Holds test 2256 2280 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 2256 24 (by kernel_check_true))
private theorem p2280 : Holds test 2280 2304 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 2280 24 (by kernel_check_true))
private theorem p2304 : Holds test 2304 2328 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 2304 24 (by kernel_check_true))

theorem markedFrom2232Part00 : Holds test 2232 2328 :=
  (join (join p2232 p2256) (join p2280 p2304))

end Levine.RankFourMarked
