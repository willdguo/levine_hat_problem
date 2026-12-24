import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p384 : Holds test 384 408 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 384 24 (by kernel_check_true))
private theorem p408 : Holds test 408 432 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 408 24 (by kernel_check_true))
private theorem p432 : Holds test 432 456 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 432 24 (by kernel_check_true))
private theorem p456 : Holds test 456 480 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 456 24 (by kernel_check_true))

theorem markedFrom0Part04 : Holds test 384 480 :=
  (join (join p384 p408) (join p432 p456))

end Levine.RankFourMarked
