import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p2678 : Holds shared 2678 2700 := @tile shared 2678 22 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
