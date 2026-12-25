import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p3531 : Holds shared 3531 3533 := @tile shared 3531 2 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
