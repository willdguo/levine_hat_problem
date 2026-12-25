import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p2549 : Holds shared 2549 2550 := @tile shared 2549 1 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
