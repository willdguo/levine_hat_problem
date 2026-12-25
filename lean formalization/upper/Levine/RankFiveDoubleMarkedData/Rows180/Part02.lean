import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p3858 : Holds shared 3858 3864 := @tile shared 3858 6 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
