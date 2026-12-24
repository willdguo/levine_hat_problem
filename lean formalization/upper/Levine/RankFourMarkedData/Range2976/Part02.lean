import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p3168 : Holds test 3168 3192 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3168 24 (by kernel_check_true))
private theorem p3192 : Holds test 3192 3216 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3192 24 (by kernel_check_true))
private theorem p3216 : Holds test 3216 3240 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3216 24 (by kernel_check_true))
private theorem p3240 : Holds test 3240 3264 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3240 24 (by kernel_check_true))

theorem markedFrom2976Part02 : Holds test 3168 3264 :=
  (join (join p3168 p3192) (join p3216 p3240))

end Levine.RankFourMarked
