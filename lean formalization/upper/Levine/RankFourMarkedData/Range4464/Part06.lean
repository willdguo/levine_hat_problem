import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p5040 : Holds test 5040 5064 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 5040 24 (by kernel_check_true))
private theorem p5064 : Holds test 5064 5088 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 5064 24 (by kernel_check_true))
private theorem p5088 : Holds test 5088 5112 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 5088 24 (by kernel_check_true))
private theorem p5112 : Holds test 5112 5136 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 5112 24 (by kernel_check_true))

theorem markedFrom4464Part06 : Holds test 5040 5136 :=
  (join (join p5040 p5064) (join p5088 p5112))

end Levine.RankFourMarked
