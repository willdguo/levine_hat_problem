import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p2821 : Holds shared 2821 2829 := @tile shared 2821 8 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
