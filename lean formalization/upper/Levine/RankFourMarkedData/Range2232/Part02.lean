import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p2424 : Holds test 2424 2448 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 2424 24 (by kernel_check_true))
private theorem p2448 : Holds test 2448 2472 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 2448 24 (by kernel_check_true))
private theorem p2472 : Holds test 2472 2496 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 2472 24 (by kernel_check_true))
private theorem p2496 : Holds test 2496 2520 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 2496 24 (by kernel_check_true))

theorem markedFrom2232Part02 : Holds test 2424 2520 :=
  (join (join p2424 p2448) (join p2472 p2496))

end Levine.RankFourMarked
