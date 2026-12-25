import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p3285 : Holds shared 3285 3328 := @tile shared 3285 43 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
