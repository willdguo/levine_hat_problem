import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1566 : Holds cached 1566 1567 := @tile cached 1566 1 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
