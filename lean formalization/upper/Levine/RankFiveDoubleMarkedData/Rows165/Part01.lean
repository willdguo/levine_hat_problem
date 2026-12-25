import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p3493 : Holds shared 3493 3529 := @tile shared 3493 36 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
