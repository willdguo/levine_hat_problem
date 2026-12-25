import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1355 : Holds cached 1355 1362 := @tile cached 1355 7 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
