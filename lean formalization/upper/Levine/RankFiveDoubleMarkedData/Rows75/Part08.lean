import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1663 : Holds cached 1663 1681 := @tile cached 1663 18 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
