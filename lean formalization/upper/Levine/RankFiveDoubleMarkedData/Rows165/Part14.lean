import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p3808 : Holds shared 3808 3821 := @tile shared 3808 13 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
