import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p2904 : Holds shared 2904 2905 := @tile shared 2904 1 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
