import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1689 : Holds cached 1689 1725 := @tile cached 1689 36 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
