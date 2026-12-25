import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p2602 : Holds shared 2602 2641 := @tile shared 2602 39 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
