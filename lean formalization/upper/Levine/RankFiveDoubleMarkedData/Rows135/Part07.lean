import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p2815 : Holds shared 2815 2821 := @tile shared 2815 6 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
