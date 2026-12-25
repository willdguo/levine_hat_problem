import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p3264 : Holds shared 3264 3285 := @tile shared 3264 21 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
