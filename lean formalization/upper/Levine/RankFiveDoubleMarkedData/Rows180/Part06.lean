import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p3883 : Holds shared 3883 3966 := @tile shared 3883 83 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
