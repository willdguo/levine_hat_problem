import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1733 : Holds cached 1733 1736 := @tile cached 1733 3 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
