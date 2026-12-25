import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1877 : Holds cached 1877 1886 := @tile cached 1877 9 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
