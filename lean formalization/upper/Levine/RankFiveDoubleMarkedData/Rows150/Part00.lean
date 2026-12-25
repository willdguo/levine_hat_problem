import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p2979 : Holds shared 2979 3020 := @tile shared 2979 41 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
