import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p3419 : Holds shared 3419 3434 := @tile shared 3419 15 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
