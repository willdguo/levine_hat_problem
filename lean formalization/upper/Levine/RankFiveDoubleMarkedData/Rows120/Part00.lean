import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p2439 : Holds shared 2439 2443 := @tile shared 2439 4 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
