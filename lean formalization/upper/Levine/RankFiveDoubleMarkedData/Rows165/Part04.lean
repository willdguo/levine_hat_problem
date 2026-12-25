import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p3533 : Holds shared 3533 3574 := @tile shared 3533 41 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
