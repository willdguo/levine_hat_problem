import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p3024 : Holds shared 3024 3058 := @tile shared 3024 34 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
