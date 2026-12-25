import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p3595 : Holds shared 3595 3666 := @tile shared 3595 71 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
