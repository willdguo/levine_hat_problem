import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1631 : Holds cached 1631 1663 := @tile cached 1631 32 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
