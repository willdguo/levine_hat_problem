import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p4944 : Holds test 4944 4968 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4944 24 (by kernel_check_true))
private theorem p4968 : Holds test 4968 4992 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4968 24 (by kernel_check_true))
private theorem p4992 : Holds test 4992 5016 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4992 24 (by kernel_check_true))
private theorem p5016 : Holds test 5016 5040 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 5016 24 (by kernel_check_true))

theorem markedFrom4464Part05 : Holds test 4944 5040 :=
  (join (join p4944 p4968) (join p4992 p5016))

end Levine.RankFourMarked
