import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p2328 : Holds test 2328 2352 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 2328 24 (by kernel_check_true))
private theorem p2352 : Holds test 2352 2376 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 2352 24 (by kernel_check_true))
private theorem p2376 : Holds test 2376 2400 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 2376 24 (by kernel_check_true))
private theorem p2400 : Holds test 2400 2424 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 2400 24 (by kernel_check_true))

theorem markedFrom2232Part01 : Holds test 2328 2424 :=
  (join (join p2328 p2352) (join p2376 p2400))

end Levine.RankFourMarked
