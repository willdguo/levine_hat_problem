import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p3966 : Holds shared 3966 3980 := @tile shared 3966 14 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
