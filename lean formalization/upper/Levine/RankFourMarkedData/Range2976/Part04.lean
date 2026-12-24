import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p3360 : Holds test 3360 3384 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3360 24 (by kernel_check_true))
private theorem p3384 : Holds test 3384 3408 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3384 24 (by kernel_check_true))
private theorem p3408 : Holds test 3408 3432 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3408 24 (by kernel_check_true))
private theorem p3432 : Holds test 3432 3456 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3432 24 (by kernel_check_true))

theorem markedFrom2976Part04 : Holds test 3360 3456 :=
  (join (join p3360 p3384) (join p3408 p3432))

end Levine.RankFourMarked
