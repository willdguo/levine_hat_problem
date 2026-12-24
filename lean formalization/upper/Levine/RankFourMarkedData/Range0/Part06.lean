import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p576 : Holds test 576 600 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 576 24 (by kernel_check_true))
private theorem p600 : Holds test 600 624 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 600 24 (by kernel_check_true))
private theorem p624 : Holds test 624 648 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 624 24 (by kernel_check_true))
private theorem p648 : Holds test 648 672 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 648 24 (by kernel_check_true))

theorem markedFrom0Part06 : Holds test 576 672 :=
  (join (join p576 p600) (join p624 p648))

end Levine.RankFourMarked
