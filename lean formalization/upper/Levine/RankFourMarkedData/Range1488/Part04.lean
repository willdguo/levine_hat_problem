import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p1872 : Holds test 1872 1896 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1872 24 (by kernel_check_true))
private theorem p1896 : Holds test 1896 1920 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1896 24 (by kernel_check_true))
private theorem p1920 : Holds test 1920 1944 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1920 24 (by kernel_check_true))
private theorem p1944 : Holds test 1944 1968 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1944 24 (by kernel_check_true))

theorem markedFrom1488Part04 : Holds test 1872 1968 :=
  (join (join p1872 p1896) (join p1920 p1944))

end Levine.RankFourMarked
