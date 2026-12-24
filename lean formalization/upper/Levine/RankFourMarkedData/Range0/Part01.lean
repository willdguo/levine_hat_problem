import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p96 : Holds test 96 120 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 96 24 (by kernel_check_true))
private theorem p120 : Holds test 120 144 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 120 24 (by kernel_check_true))
private theorem p144 : Holds test 144 168 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 144 24 (by kernel_check_true))
private theorem p168 : Holds test 168 192 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 168 24 (by kernel_check_true))

theorem markedFrom0Part01 : Holds test 96 192 :=
  (join (join p96 p120) (join p144 p168))

end Levine.RankFourMarked
