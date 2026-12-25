import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p2742 : Holds shared 2742 2747 := @tile shared 2742 5 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
