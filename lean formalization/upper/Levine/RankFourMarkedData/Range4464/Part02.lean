import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p4656 : Holds test 4656 4680 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4656 24 (by kernel_check_true))
private theorem p4680 : Holds test 4680 4704 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4680 24 (by kernel_check_true))
private theorem p4704 : Holds test 4704 4728 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4704 24 (by kernel_check_true))
private theorem p4728 : Holds test 4728 4752 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4728 24 (by kernel_check_true))

theorem markedFrom4464Part02 : Holds test 4656 4752 :=
  (join (join p4656 p4680) (join p4704 p4728))

end Levine.RankFourMarked
