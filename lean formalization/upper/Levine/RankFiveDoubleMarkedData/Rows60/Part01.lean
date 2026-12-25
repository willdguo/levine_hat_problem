import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1319 : Holds cached 1319 1340 := @tile cached 1319 21 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
