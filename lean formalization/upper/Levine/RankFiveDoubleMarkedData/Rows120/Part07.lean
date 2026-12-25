import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p2550 : Holds shared 2550 2602 := @tile shared 2550 52 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
