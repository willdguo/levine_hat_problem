import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p2712 : Holds test 2712 2736 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 2712 24 (by kernel_check_true))
private theorem p2736 : Holds test 2736 2760 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 2736 24 (by kernel_check_true))
private theorem p2760 : Holds test 2760 2784 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 2760 24 (by kernel_check_true))
private theorem p2784 : Holds test 2784 2808 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 2784 24 (by kernel_check_true))

theorem markedFrom2232Part05 : Holds test 2712 2808 :=
  (join (join p2712 p2736) (join p2760 p2784))

end Levine.RankFourMarked
