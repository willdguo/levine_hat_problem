import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p3186 : Holds shared 3186 3264 := @tile shared 3186 78 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
