import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p744 : Holds test 744 768 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 744 24 (by kernel_check_true))
private theorem p768 : Holds test 768 792 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 768 24 (by kernel_check_true))
private theorem p792 : Holds test 792 816 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 792 24 (by kernel_check_true))
private theorem p816 : Holds test 816 840 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 816 24 (by kernel_check_true))

theorem markedFrom744Part00 : Holds test 744 840 :=
  (join (join p744 p768) (join p792 p816))

end Levine.RankFourMarked
