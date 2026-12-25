import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p3111 : Holds shared 3111 3115 := @tile shared 3111 4 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
