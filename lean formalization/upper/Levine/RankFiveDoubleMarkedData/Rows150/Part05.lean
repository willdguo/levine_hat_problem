import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p3097 : Holds shared 3097 3111 := @tile shared 3097 14 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
