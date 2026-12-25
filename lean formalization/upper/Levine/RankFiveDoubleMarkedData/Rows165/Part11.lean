import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p3738 : Holds shared 3738 3763 := @tile shared 3738 25 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
