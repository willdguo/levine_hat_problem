import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p1776 : Holds test 1776 1800 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1776 24 (by kernel_check_true))
private theorem p1800 : Holds test 1800 1824 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1800 24 (by kernel_check_true))
private theorem p1824 : Holds test 1824 1848 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1824 24 (by kernel_check_true))
private theorem p1848 : Holds test 1848 1872 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1848 24 (by kernel_check_true))

theorem markedFrom1488Part03 : Holds test 1776 1872 :=
  (join (join p1776 p1800) (join p1824 p1848))

end Levine.RankFourMarked
