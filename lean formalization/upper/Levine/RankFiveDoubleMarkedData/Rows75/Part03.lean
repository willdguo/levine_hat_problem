import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1524 : Holds cached 1524 1561 := @tile cached 1524 37 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
