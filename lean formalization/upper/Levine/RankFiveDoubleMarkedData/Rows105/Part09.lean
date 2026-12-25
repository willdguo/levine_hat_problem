import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p2228 : Holds cached 2228 2261 := @tile cached 2228 33 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
