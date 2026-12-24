import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p1224 : Holds test 1224 1248 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1224 24 (by kernel_check_true))
private theorem p1248 : Holds test 1248 1272 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1248 24 (by kernel_check_true))
private theorem p1272 : Holds test 1272 1296 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1272 24 (by kernel_check_true))
private theorem p1296 : Holds test 1296 1320 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1296 24 (by kernel_check_true))

theorem markedFrom744Part05 : Holds test 1224 1320 :=
  (join (join p1224 p1248) (join p1272 p1296))

end Levine.RankFourMarked
