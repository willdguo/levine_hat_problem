import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p2750 : Holds shared 2750 2771 := @tile shared 2750 21 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
