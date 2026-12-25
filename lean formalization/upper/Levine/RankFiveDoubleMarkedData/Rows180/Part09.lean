import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p4003 : Holds shared 4003 4020 := @tile shared 4003 17 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
