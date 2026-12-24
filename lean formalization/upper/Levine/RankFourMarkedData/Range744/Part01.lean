import Levine.RankFourMarkedPairFast
import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p840 : Holds test 840 864 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 840 24 (by kernel_check_true))
private theorem p864 : Holds test 864 888 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 864 24 (by kernel_check_true))
private theorem p888 : Holds test 888 912 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 888 24 (by kernel_check_true))
private theorem p912 : Holds test 912 936 := by simpa only [Fast.pairAccept_eq] using (@tile Fast.pairAccept 912 24 (by kernel_check_true))

theorem markedFrom744Part01 : Holds test 840 936 :=
  (join (join p840 p864) (join p888 p912))

end Levine.RankFourMarked
