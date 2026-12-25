import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p3871 : Holds shared 3871 3883 := @tile shared 3871 12 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
