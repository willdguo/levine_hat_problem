import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1866 : Holds cached 1866 1877 := @tile cached 1866 11 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
