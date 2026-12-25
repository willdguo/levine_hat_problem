import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p3434 : Holds shared 3434 3462 := @tile shared 3434 28 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
