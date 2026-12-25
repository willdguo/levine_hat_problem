import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1863 : Holds cached 1863 1866 := @tile cached 1863 3 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
