import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p936 : Holds test 936 960 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 936 24 (by kernel_check_true))
private theorem p960 : Holds test 960 984 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 960 24 (by kernel_check_true))
private theorem p984 : Holds test 984 1008 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 984 24 (by kernel_check_true))
private theorem p1008 : Holds test 1008 1032 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 1008 24 (by kernel_check_true))

theorem markedFrom744Part02 : Holds test 936 1032 :=
  (join (join p936 p960) (join p984 p1008))

end Levine.RankFourMarked
