import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p2641 : Holds shared 2641 2678 := @tile shared 2641 37 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
