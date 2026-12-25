import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p2081 : Holds cached 2081 2228 := @tile cached 2081 147 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
