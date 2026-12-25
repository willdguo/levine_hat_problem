import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p3020 : Holds shared 3020 3024 := @tile shared 3020 4 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
