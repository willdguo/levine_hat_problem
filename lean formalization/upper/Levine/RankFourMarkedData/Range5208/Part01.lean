import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p5304 : Holds test 5304 5328 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 5304 24 (by kernel_check_true))
private theorem p5328 : Holds test 5328 5352 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 5328 24 (by kernel_check_true))
private theorem p5352 : Holds test 5352 5376 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 5352 24 (by kernel_check_true))
private theorem p5376 : Holds test 5376 5400 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 5376 24 (by kernel_check_true))

theorem markedFrom5208Part01 : Holds test 5304 5400 :=
  (join (join p5304 p5328) (join p5352 p5376))

end Levine.RankFourMarked
