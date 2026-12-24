import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p3720 : Holds test 3720 3744 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3720 24 (by kernel_check_true))
private theorem p3744 : Holds test 3744 3768 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3744 24 (by kernel_check_true))
private theorem p3768 : Holds test 3768 3792 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3768 24 (by kernel_check_true))
private theorem p3792 : Holds test 3792 3816 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3792 24 (by kernel_check_true))

theorem markedFrom3720Part00 : Holds test 3720 3816 :=
  (join (join p3720 p3744) (join p3768 p3792))

end Levine.RankFourMarked
