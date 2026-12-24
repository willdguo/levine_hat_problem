import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p192 : Holds test 192 216 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 192 24 (by kernel_check_true))
private theorem p216 : Holds test 216 240 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 216 24 (by kernel_check_true))
private theorem p240 : Holds test 240 264 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 240 24 (by kernel_check_true))
private theorem p264 : Holds test 264 288 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 264 24 (by kernel_check_true))

theorem markedFrom0Part02 : Holds test 192 288 :=
  (join (join p192 p216) (join p240 p264))

end Levine.RankFourMarked
