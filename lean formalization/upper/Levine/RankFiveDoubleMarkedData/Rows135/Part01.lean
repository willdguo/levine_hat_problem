import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p2747 : Holds shared 2747 2749 := @tile shared 2747 2 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
