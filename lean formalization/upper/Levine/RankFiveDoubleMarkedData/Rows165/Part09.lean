import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p3733 : Holds shared 3733 3736 := @tile shared 3733 3 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
