import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p2447 : Holds shared 2447 2512 := @tile shared 2447 65 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
