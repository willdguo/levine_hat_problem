import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p4464 : Holds test 4464 4488 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4464 24 (by kernel_check_true))
private theorem p4488 : Holds test 4488 4512 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4488 24 (by kernel_check_true))
private theorem p4512 : Holds test 4512 4536 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4512 24 (by kernel_check_true))
private theorem p4536 : Holds test 4536 4560 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4536 24 (by kernel_check_true))

theorem markedFrom4464Part00 : Holds test 4464 4560 :=
  (join (join p4464 p4488) (join p4512 p4536))

end Levine.RankFourMarked
