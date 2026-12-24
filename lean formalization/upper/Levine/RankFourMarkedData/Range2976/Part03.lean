import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p3264 : Holds test 3264 3288 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3264 24 (by kernel_check_true))
private theorem p3288 : Holds test 3288 3312 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3288 24 (by kernel_check_true))
private theorem p3312 : Holds test 3312 3336 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3312 24 (by kernel_check_true))
private theorem p3336 : Holds test 3336 3360 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3336 24 (by kernel_check_true))

theorem markedFrom2976Part03 : Holds test 3264 3360 :=
  (join (join p3264 p3288) (join p3312 p3336))

end Levine.RankFourMarked
