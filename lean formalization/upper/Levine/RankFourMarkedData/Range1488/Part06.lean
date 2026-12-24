import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p2064 : Holds test 2064 2088 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 2064 24 (by kernel_check_true))
private theorem p2088 : Holds test 2088 2112 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 2088 24 (by kernel_check_true))
private theorem p2112 : Holds test 2112 2136 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 2112 24 (by kernel_check_true))
private theorem p2136 : Holds test 2136 2160 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 2136 24 (by kernel_check_true))

theorem markedFrom1488Part06 : Holds test 2064 2160 :=
  (join (join p2064 p2088) (join p2112 p2136))

end Levine.RankFourMarked
