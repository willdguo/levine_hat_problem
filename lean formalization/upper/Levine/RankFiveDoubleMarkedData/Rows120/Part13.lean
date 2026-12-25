import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p2708 : Holds shared 2708 2735 := @tile shared 2708 27 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
