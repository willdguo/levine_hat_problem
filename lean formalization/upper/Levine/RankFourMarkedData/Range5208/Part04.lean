import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p5592 : Holds test 5592 5616 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 5592 24 (by kernel_check_true))
private theorem p5616 : Holds test 5616 5640 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 5616 24 (by kernel_check_true))
private theorem p5640 : Holds test 5640 5664 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 5640 24 (by kernel_check_true))
private theorem p5664 : Holds test 5664 5688 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 5664 24 (by kernel_check_true))

theorem markedFrom5208Part04 : Holds test 5592 5688 :=
  (join (join p5592 p5616) (join p5640 p5664))

end Levine.RankFourMarked
