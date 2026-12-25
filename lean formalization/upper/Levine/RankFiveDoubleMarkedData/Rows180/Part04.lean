import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p3866 : Holds shared 3866 3871 := @tile shared 3866 5 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
