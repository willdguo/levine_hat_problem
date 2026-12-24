import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p1032 : Holds test 1032 1056 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1032 24 (by kernel_check_true))
private theorem p1056 : Holds test 1056 1080 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1056 24 (by kernel_check_true))
private theorem p1080 : Holds test 1080 1104 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1080 24 (by kernel_check_true))
private theorem p1104 : Holds test 1104 1128 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1104 24 (by kernel_check_true))

theorem markedFrom744Part03 : Holds test 1032 1128 :=
  (join (join p1032 p1056) (join p1080 p1104))

end Levine.RankFourMarked
