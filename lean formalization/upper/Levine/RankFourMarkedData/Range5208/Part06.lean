import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p5784 : Holds test 5784 5808 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 5784 24 (by kernel_check_true))
private theorem p5808 : Holds test 5808 5832 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 5808 24 (by kernel_check_true))
private theorem p5832 : Holds test 5832 5856 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 5832 24 (by kernel_check_true))
private theorem p5856 : Holds test 5856 5880 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 5856 24 (by kernel_check_true))

theorem markedFrom5208Part06 : Holds test 5784 5880 :=
  (join (join p5784 p5808) (join p5832 p5856))

end Levine.RankFourMarked
