import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1385 : Holds cached 1385 1459 := @tile cached 1385 74 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
