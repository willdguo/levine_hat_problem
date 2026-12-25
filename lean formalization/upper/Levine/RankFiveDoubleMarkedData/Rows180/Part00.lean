import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p3821 : Holds shared 3821 3840 := @tile shared 3821 19 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
