import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1508 : Holds cached 1508 1513 := @tile cached 1508 5 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
