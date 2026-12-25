import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p2704 : Holds shared 2704 2708 := @tile shared 2704 4 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
