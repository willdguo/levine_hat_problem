import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p0 : Holds test 0 24 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 0 24 (by kernel_check_true))
private theorem p24 : Holds test 24 48 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 24 24 (by kernel_check_true))
private theorem p48 : Holds test 48 72 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 48 24 (by kernel_check_true))
private theorem p72 : Holds test 72 96 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 72 24 (by kernel_check_true))

theorem markedFrom0Part00 : Holds test 0 96 :=
  (join (join p0 p24) (join p48 p72))

end Levine.RankFourMarked
