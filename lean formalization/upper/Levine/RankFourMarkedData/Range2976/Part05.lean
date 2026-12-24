import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p3456 : Holds test 3456 3480 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3456 24 (by kernel_check_true))
private theorem p3480 : Holds test 3480 3504 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3480 24 (by kernel_check_true))
private theorem p3504 : Holds test 3504 3528 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3504 24 (by kernel_check_true))
private theorem p3528 : Holds test 3528 3552 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3528 24 (by kernel_check_true))

theorem markedFrom2976Part05 : Holds test 3456 3552 :=
  (join (join p3456 p3480) (join p3504 p3528))

end Levine.RankFourMarked
