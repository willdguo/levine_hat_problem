import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p4392 : Holds test 4392 4416 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4392 24 (by kernel_check_true))
private theorem p4416 : Holds test 4416 4440 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4416 24 (by kernel_check_true))
private theorem p4440 : Holds test 4440 4464 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4440 24 (by kernel_check_true))

theorem markedFrom3720Part07 : Holds test 4392 4464 :=
  (join p4392 (join p4416 p4440))

end Levine.RankFourMarked
