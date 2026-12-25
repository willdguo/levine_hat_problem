import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1904 : Holds cached 1904 1909 := @tile cached 1904 5 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
