import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p2830 : Holds shared 2830 2903 := @tile shared 2830 73 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
