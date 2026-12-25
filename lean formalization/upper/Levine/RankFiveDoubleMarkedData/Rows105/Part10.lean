import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p2261 : Holds cached 2261 2286 := @tile cached 2261 25 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
