import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p2976 : Holds test 2976 3000 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 2976 24 (by kernel_check_true))
private theorem p3000 : Holds test 3000 3024 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3000 24 (by kernel_check_true))
private theorem p3024 : Holds test 3024 3048 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3024 24 (by kernel_check_true))
private theorem p3048 : Holds test 3048 3072 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3048 24 (by kernel_check_true))

theorem markedFrom2976Part00 : Holds test 2976 3072 :=
  (join (join p2976 p3000) (join p3024 p3048))

end Levine.RankFourMarked
