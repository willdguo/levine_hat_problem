import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1366 : Holds cached 1366 1374 := @tile cached 1366 8 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
