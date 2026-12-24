import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p2616 : Holds test 2616 2640 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 2616 24 (by kernel_check_true))
private theorem p2640 : Holds test 2640 2664 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 2640 24 (by kernel_check_true))
private theorem p2664 : Holds test 2664 2688 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 2664 24 (by kernel_check_true))
private theorem p2688 : Holds test 2688 2712 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 2688 24 (by kernel_check_true))

theorem markedFrom2232Part04 : Holds test 2616 2712 :=
  (join (join p2616 p2640) (join p2664 p2688))

end Levine.RankFourMarked
