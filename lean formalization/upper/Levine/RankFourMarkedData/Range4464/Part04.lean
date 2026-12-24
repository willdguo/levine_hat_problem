import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p4848 : Holds test 4848 4872 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4848 24 (by kernel_check_true))
private theorem p4872 : Holds test 4872 4896 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4872 24 (by kernel_check_true))
private theorem p4896 : Holds test 4896 4920 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4896 24 (by kernel_check_true))
private theorem p4920 : Holds test 4920 4944 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4920 24 (by kernel_check_true))

theorem markedFrom4464Part04 : Holds test 4848 4944 :=
  (join (join p4848 p4872) (join p4896 p4920))

end Levine.RankFourMarked
