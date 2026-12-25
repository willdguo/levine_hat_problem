import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1962 : Holds cached 1962 2000 := @tile cached 1962 38 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
