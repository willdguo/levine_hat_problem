import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p3648 : Holds test 3648 3672 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3648 24 (by kernel_check_true))
private theorem p3672 : Holds test 3672 3696 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3672 24 (by kernel_check_true))
private theorem p3696 : Holds test 3696 3720 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3696 24 (by kernel_check_true))

theorem markedFrom2976Part07 : Holds test 3648 3720 :=
  (join p3648 (join p3672 p3696))

end Levine.RankFourMarked
