import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1353 : Holds cached 1353 1355 := @tile cached 1353 2 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
