import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p3864 : Holds shared 3864 3866 := @tile shared 3864 2 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
