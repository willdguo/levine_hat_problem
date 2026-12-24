import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p480 : Holds test 480 504 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 480 24 (by kernel_check_true))
private theorem p504 : Holds test 504 528 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 504 24 (by kernel_check_true))
private theorem p528 : Holds test 528 552 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 528 24 (by kernel_check_true))
private theorem p552 : Holds test 552 576 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 552 24 (by kernel_check_true))

theorem markedFrom0Part05 : Holds test 480 576 :=
  (join (join p480 p504) (join p528 p552))

end Levine.RankFourMarked
