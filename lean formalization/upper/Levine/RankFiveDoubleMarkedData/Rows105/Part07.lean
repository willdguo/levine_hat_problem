import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p2038 : Holds cached 2038 2081 := @tile cached 2038 43 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
