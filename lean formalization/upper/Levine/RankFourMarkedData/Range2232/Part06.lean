import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p2808 : Holds test 2808 2832 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 2808 24 (by kernel_check_true))
private theorem p2832 : Holds test 2832 2856 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 2832 24 (by kernel_check_true))
private theorem p2856 : Holds test 2856 2880 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 2856 24 (by kernel_check_true))
private theorem p2880 : Holds test 2880 2904 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 2880 24 (by kernel_check_true))

theorem markedFrom2232Part06 : Holds test 2808 2904 :=
  (join (join p2808 p2832) (join p2856 p2880))

end Levine.RankFourMarked
