import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1303 : Holds cached 1303 1319 := @tile cached 1303 16 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
