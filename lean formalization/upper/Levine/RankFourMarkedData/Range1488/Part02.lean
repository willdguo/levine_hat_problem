import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p1680 : Holds test 1680 1704 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1680 24 (by kernel_check_true))
private theorem p1704 : Holds test 1704 1728 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1704 24 (by kernel_check_true))
private theorem p1728 : Holds test 1728 1752 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1728 24 (by kernel_check_true))
private theorem p1752 : Holds test 1752 1776 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1752 24 (by kernel_check_true))

theorem markedFrom1488Part02 : Holds test 1680 1776 :=
  (join (join p1680 p1704) (join p1728 p1752))

end Levine.RankFourMarked
