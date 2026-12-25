import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p3529 : Holds shared 3529 3531 := @tile shared 3529 2 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
