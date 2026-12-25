import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1459 : Holds cached 1459 1501 := @tile cached 1459 42 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
