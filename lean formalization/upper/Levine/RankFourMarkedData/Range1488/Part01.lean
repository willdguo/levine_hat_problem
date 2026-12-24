import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p1584 : Holds test 1584 1608 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1584 24 (by kernel_check_true))
private theorem p1608 : Holds test 1608 1632 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1608 24 (by kernel_check_true))
private theorem p1632 : Holds test 1632 1656 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1632 24 (by kernel_check_true))
private theorem p1656 : Holds test 1656 1680 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1656 24 (by kernel_check_true))

theorem markedFrom1488Part01 : Holds test 1584 1680 :=
  (join (join p1584 p1608) (join p1632 p1656))

end Levine.RankFourMarked
