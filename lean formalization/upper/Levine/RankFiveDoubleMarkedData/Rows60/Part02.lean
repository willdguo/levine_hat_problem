import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1340 : Holds cached 1340 1353 := @tile cached 1340 13 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
