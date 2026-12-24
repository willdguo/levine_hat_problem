import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p3912 : Holds test 3912 3936 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3912 24 (by kernel_check_true))
private theorem p3936 : Holds test 3936 3960 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3936 24 (by kernel_check_true))
private theorem p3960 : Holds test 3960 3984 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3960 24 (by kernel_check_true))
private theorem p3984 : Holds test 3984 4008 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3984 24 (by kernel_check_true))

theorem markedFrom3720Part02 : Holds test 3912 4008 :=
  (join (join p3912 p3936) (join p3960 p3984))

end Levine.RankFourMarked
