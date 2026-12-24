import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p4296 : Holds test 4296 4320 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4296 24 (by kernel_check_true))
private theorem p4320 : Holds test 4320 4344 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4320 24 (by kernel_check_true))
private theorem p4344 : Holds test 4344 4368 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4344 24 (by kernel_check_true))
private theorem p4368 : Holds test 4368 4392 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4368 24 (by kernel_check_true))

theorem markedFrom3720Part06 : Holds test 4296 4392 :=
  (join (join p4296 p4320) (join p4344 p4368))

end Levine.RankFourMarked
