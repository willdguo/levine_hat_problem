import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p5400 : Holds test 5400 5424 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 5400 24 (by kernel_check_true))
private theorem p5424 : Holds test 5424 5448 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 5424 24 (by kernel_check_true))
private theorem p5448 : Holds test 5448 5472 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 5448 24 (by kernel_check_true))
private theorem p5472 : Holds test 5472 5496 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 5472 24 (by kernel_check_true))

theorem markedFrom5208Part02 : Holds test 5400 5496 :=
  (join (join p5400 p5424) (join p5448 p5472))

end Levine.RankFourMarked
