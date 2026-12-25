import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p2017 : Holds cached 2017 2038 := @tile cached 2017 21 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
