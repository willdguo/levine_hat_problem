import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p4008 : Holds test 4008 4032 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4008 24 (by kernel_check_true))
private theorem p4032 : Holds test 4032 4056 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4032 24 (by kernel_check_true))
private theorem p4056 : Holds test 4056 4080 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4056 24 (by kernel_check_true))
private theorem p4080 : Holds test 4080 4104 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 4080 24 (by kernel_check_true))

theorem markedFrom3720Part03 : Holds test 4008 4104 :=
  (join (join p4008 p4032) (join p4056 p4080))

end Levine.RankFourMarked
