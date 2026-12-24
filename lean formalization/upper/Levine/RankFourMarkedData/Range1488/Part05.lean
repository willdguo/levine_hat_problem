import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p1968 : Holds test 1968 1992 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1968 24 (by kernel_check_true))
private theorem p1992 : Holds test 1992 2016 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1992 24 (by kernel_check_true))
private theorem p2016 : Holds test 2016 2040 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 2016 24 (by kernel_check_true))
private theorem p2040 : Holds test 2040 2064 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 2040 24 (by kernel_check_true))

theorem markedFrom1488Part05 : Holds test 1968 2064 :=
  (join (join p1968 p1992) (join p2016 p2040))

end Levine.RankFourMarked
