import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1513 : Holds cached 1513 1522 := @tile cached 1513 9 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
