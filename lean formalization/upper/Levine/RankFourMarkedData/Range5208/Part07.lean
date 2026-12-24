import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p5880 : Holds test 5880 5904 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 5880 24 (by kernel_check_true))
private theorem p5904 : Holds test 5904 5928 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 5904 24 (by kernel_check_true))
private theorem p5928 : Holds test 5928 5952 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 5928 24 (by kernel_check_true))

theorem markedFrom5208Part07 : Holds test 5880 5952 :=
  (join p5880 (join p5904 p5928))

end Levine.RankFourMarked
