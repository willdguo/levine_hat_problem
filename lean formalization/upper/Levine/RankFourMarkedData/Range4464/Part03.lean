import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p4752 : Holds test 4752 4776 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4752 24 (by kernel_check_true))
private theorem p4776 : Holds test 4776 4800 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4776 24 (by kernel_check_true))
private theorem p4800 : Holds test 4800 4824 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4800 24 (by kernel_check_true))
private theorem p4824 : Holds test 4824 4848 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4824 24 (by kernel_check_true))

theorem markedFrom4464Part03 : Holds test 4752 4848 :=
  (join (join p4752 p4776) (join p4800 p4824))

end Levine.RankFourMarked
