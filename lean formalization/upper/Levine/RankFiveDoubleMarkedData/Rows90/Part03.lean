import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1811 : Holds cached 1811 1818 := @tile cached 1811 7 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
