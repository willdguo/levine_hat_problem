import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p3552 : Holds test 3552 3576 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3552 24 (by kernel_check_true))
private theorem p3576 : Holds test 3576 3600 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3576 24 (by kernel_check_true))
private theorem p3600 : Holds test 3600 3624 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3600 24 (by kernel_check_true))
private theorem p3624 : Holds test 3624 3648 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3624 24 (by kernel_check_true))

theorem markedFrom2976Part06 : Holds test 3552 3648 :=
  (join (join p3552 p3576) (join p3600 p3624))

end Levine.RankFourMarked
