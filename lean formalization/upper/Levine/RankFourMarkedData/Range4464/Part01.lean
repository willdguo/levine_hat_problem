import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p4560 : Holds test 4560 4584 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4560 24 (by kernel_check_true))
private theorem p4584 : Holds test 4584 4608 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4584 24 (by kernel_check_true))
private theorem p4608 : Holds test 4608 4632 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4608 24 (by kernel_check_true))
private theorem p4632 : Holds test 4632 4656 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4632 24 (by kernel_check_true))

theorem markedFrom4464Part01 : Holds test 4560 4656 :=
  (join (join p4560 p4584) (join p4608 p4632))

end Levine.RankFourMarked
