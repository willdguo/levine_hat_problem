import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p3587 : Holds shared 3587 3595 := @tile shared 3587 8 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
