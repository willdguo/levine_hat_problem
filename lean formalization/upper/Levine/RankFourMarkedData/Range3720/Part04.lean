import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p4104 : Holds test 4104 4128 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4104 24 (by kernel_check_true))
private theorem p4128 : Holds test 4128 4152 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4128 24 (by kernel_check_true))
private theorem p4152 : Holds test 4152 4176 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4152 24 (by kernel_check_true))
private theorem p4176 : Holds test 4176 4200 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4176 24 (by kernel_check_true))

theorem markedFrom3720Part04 : Holds test 4104 4200 :=
  (join (join p4104 p4128) (join p4152 p4176))

end Levine.RankFourMarked
