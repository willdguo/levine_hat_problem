import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p3840 : Holds shared 3840 3858 := @tile shared 3840 18 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
