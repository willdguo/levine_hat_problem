import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p672 : Holds test 672 696 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 672 24 (by kernel_check_true))
private theorem p696 : Holds test 696 720 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 696 24 (by kernel_check_true))
private theorem p720 : Holds test 720 744 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 720 24 (by kernel_check_true))

theorem markedFrom0Part07 : Holds test 672 744 :=
  (join p672 (join p696 p720))

end Levine.RankFourMarked
