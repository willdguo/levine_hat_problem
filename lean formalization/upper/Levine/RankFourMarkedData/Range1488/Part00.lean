import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p1488 : Holds test 1488 1512 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1488 24 (by kernel_check_true))
private theorem p1512 : Holds test 1512 1536 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1512 24 (by kernel_check_true))
private theorem p1536 : Holds test 1536 1560 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1536 24 (by kernel_check_true))
private theorem p1560 : Holds test 1560 1584 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1560 24 (by kernel_check_true))

theorem markedFrom1488Part00 : Holds test 1488 1584 :=
  (join (join p1488 p1512) (join p1536 p1560))

end Levine.RankFourMarked
