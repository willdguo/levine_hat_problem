import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p3058 : Holds shared 3058 3075 := @tile shared 3058 17 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
