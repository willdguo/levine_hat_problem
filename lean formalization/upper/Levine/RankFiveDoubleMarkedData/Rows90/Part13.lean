import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1909 : Holds cached 1909 1961 := @tile cached 1909 52 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
