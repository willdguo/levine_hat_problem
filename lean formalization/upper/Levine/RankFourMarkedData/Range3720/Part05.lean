import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p4200 : Holds test 4200 4224 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4200 24 (by kernel_check_true))
private theorem p4224 : Holds test 4224 4248 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4224 24 (by kernel_check_true))
private theorem p4248 : Holds test 4248 4272 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4248 24 (by kernel_check_true))
private theorem p4272 : Holds test 4272 4296 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4272 24 (by kernel_check_true))

theorem markedFrom3720Part05 : Holds test 4200 4296 :=
  (join (join p4200 p4224) (join p4248 p4272))

end Levine.RankFourMarked
