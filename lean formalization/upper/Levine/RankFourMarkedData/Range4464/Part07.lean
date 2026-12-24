import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p5136 : Holds test 5136 5160 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 5136 24 (by kernel_check_true))
private theorem p5160 : Holds test 5160 5184 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 5160 24 (by kernel_check_true))
private theorem p5184 : Holds test 5184 5208 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 5184 24 (by kernel_check_true))

theorem markedFrom4464Part07 : Holds test 5136 5208 :=
  (join p5136 (join p5160 p5184))

end Levine.RankFourMarked
