import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p2771 : Holds shared 2771 2813 := @tile shared 2771 42 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
