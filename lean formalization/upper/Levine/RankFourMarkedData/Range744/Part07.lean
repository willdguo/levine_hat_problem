import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p1416 : Holds test 1416 1440 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1416 24 (by kernel_check_true))
private theorem p1440 : Holds test 1440 1464 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1440 24 (by kernel_check_true))
private theorem p1464 : Holds test 1464 1488 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1464 24 (by kernel_check_true))

theorem markedFrom744Part07 : Holds test 1416 1488 :=
  (join p1416 (join p1440 p1464))

end Levine.RankFourMarked
