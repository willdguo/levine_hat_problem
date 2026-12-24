import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p3072 : Holds test 3072 3096 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3072 24 (by kernel_check_true))
private theorem p3096 : Holds test 3096 3120 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3096 24 (by kernel_check_true))
private theorem p3120 : Holds test 3120 3144 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3120 24 (by kernel_check_true))
private theorem p3144 : Holds test 3144 3168 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3144 24 (by kernel_check_true))

theorem markedFrom2976Part01 : Holds test 3072 3168 :=
  (join (join p3072 p3096) (join p3120 p3144))

end Levine.RankFourMarked
