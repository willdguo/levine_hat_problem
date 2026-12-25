import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1961 : Holds cached 1961 1962 := @tile cached 1961 1 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
