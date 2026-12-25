import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1744 : Holds cached 1744 1779 := @tile cached 1744 35 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
