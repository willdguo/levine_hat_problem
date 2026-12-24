import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p2904 : Holds test 2904 2928 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 2904 24 (by kernel_check_true))
private theorem p2928 : Holds test 2928 2952 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 2928 24 (by kernel_check_true))
private theorem p2952 : Holds test 2952 2976 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 2952 24 (by kernel_check_true))

theorem markedFrom2232Part07 : Holds test 2904 2976 :=
  (join p2904 (join p2928 p2952))

end Levine.RankFourMarked
