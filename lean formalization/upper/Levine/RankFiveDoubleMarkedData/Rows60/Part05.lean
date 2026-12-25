import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1362 : Holds cached 1362 1363 := @tile cached 1362 1 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
