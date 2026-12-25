import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1725 : Holds cached 1725 1731 := @tile cached 1725 6 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
