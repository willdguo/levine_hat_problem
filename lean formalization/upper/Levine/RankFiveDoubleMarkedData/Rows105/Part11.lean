import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p2286 : Holds cached 2286 2320 := @tile cached 2286 34 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
