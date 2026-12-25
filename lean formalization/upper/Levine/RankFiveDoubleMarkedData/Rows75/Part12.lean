import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1731 : Holds cached 1731 1733 := @tile cached 1731 2 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
