import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p288 : Holds test 288 312 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 288 24 (by kernel_check_true))
private theorem p312 : Holds test 312 336 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 312 24 (by kernel_check_true))
private theorem p336 : Holds test 336 360 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 336 24 (by kernel_check_true))
private theorem p360 : Holds test 360 384 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 360 24 (by kernel_check_true))

theorem markedFrom0Part03 : Holds test 288 384 :=
  (join (join p288 p312) (join p336 p360))

end Levine.RankFourMarked
