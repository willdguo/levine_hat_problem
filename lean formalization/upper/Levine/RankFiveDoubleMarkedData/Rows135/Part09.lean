import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p2829 : Holds shared 2829 2830 := @tile shared 2829 1 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
