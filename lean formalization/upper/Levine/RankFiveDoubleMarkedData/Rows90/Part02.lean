import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1790 : Holds cached 1790 1811 := @tile cached 1790 21 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
