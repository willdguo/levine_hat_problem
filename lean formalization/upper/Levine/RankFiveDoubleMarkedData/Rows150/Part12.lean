import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p3328 : Holds shared 3328 3419 := @tile shared 3328 91 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
