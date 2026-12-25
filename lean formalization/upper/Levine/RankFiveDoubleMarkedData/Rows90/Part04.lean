import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1818 : Holds cached 1818 1821 := @tile cached 1818 3 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
