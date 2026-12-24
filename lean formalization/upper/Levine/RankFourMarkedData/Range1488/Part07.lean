import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p2160 : Holds test 2160 2184 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 2160 24 (by kernel_check_true))
private theorem p2184 : Holds test 2184 2208 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 2184 24 (by kernel_check_true))
private theorem p2208 : Holds test 2208 2232 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 2208 24 (by kernel_check_true))

theorem markedFrom1488Part07 : Holds test 2160 2232 :=
  (join p2160 (join p2184 p2208))

end Levine.RankFourMarked
