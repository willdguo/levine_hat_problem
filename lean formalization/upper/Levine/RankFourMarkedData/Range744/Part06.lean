import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p1320 : Holds test 1320 1344 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1320 24 (by kernel_check_true))
private theorem p1344 : Holds test 1344 1368 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1344 24 (by kernel_check_true))
private theorem p1368 : Holds test 1368 1392 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1368 24 (by kernel_check_true))
private theorem p1392 : Holds test 1392 1416 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1392 24 (by kernel_check_true))

theorem markedFrom744Part06 : Holds test 1320 1416 :=
  (join (join p1320 p1344) (join p1368 p1392))

end Levine.RankFourMarked
