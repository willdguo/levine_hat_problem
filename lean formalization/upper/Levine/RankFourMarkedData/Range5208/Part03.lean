import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p5496 : Holds test 5496 5520 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 5496 24 (by kernel_check_true))
private theorem p5520 : Holds test 5520 5544 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 5520 24 (by kernel_check_true))
private theorem p5544 : Holds test 5544 5568 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 5544 24 (by kernel_check_true))
private theorem p5568 : Holds test 5568 5592 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 5568 24 (by kernel_check_true))

theorem markedFrom5208Part03 : Holds test 5496 5592 :=
  (join (join p5496 p5520) (join p5544 p5568))

end Levine.RankFourMarked
