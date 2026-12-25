import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p4020 : Holds shared 4020 4042 := @tile shared 4020 22 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
