import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p5208 : Holds test 5208 5232 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 5208 24 (by kernel_check_true))
private theorem p5232 : Holds test 5232 5256 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 5232 24 (by kernel_check_true))
private theorem p5256 : Holds test 5256 5280 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 5256 24 (by kernel_check_true))
private theorem p5280 : Holds test 5280 5304 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 5280 24 (by kernel_check_true))

theorem markedFrom5208Part00 : Holds test 5208 5304 :=
  (join (join p5208 p5232) (join p5256 p5280))

end Levine.RankFourMarked
