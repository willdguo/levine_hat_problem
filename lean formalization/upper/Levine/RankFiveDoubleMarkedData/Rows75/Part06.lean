import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1567 : Holds cached 1567 1631 := @tile cached 1567 64 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
