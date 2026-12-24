import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p3816 : Holds test 3816 3840 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3816 24 (by kernel_check_true))
private theorem p3840 : Holds test 3840 3864 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3840 24 (by kernel_check_true))
private theorem p3864 : Holds test 3864 3888 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3864 24 (by kernel_check_true))
private theorem p3888 : Holds test 3888 3912 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 3888 24 (by kernel_check_true))

theorem markedFrom3720Part01 : Holds test 3816 3912 :=
  (join (join p3816 p3840) (join p3864 p3888))

end Levine.RankFourMarked
