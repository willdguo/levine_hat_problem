import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p3666 : Holds shared 3666 3733 := @tile shared 3666 67 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
