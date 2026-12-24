import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p1128 : Holds test 1128 1152 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1128 24 (by kernel_check_true))
private theorem p1152 : Holds test 1152 1176 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1152 24 (by kernel_check_true))
private theorem p1176 : Holds test 1176 1200 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1176 24 (by kernel_check_true))
private theorem p1200 : Holds test 1200 1224 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1200 24 (by kernel_check_true))

theorem markedFrom744Part04 : Holds test 1128 1224 :=
  (join (join p1128 p1152) (join p1176 p1200))

end Levine.RankFourMarked
