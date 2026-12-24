import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p5688 : Holds test 5688 5712 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 5688 24 (by kernel_check_true))
private theorem p5712 : Holds test 5712 5736 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 5712 24 (by kernel_check_true))
private theorem p5736 : Holds test 5736 5760 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 5736 24 (by kernel_check_true))
private theorem p5760 : Holds test 5760 5784 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 5760 24 (by kernel_check_true))

theorem markedFrom5208Part05 : Holds test 5688 5784 :=
  (join (join p5688 p5712) (join p5736 p5760))

end Levine.RankFourMarked
