import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p2905 : Holds shared 2905 2909 := @tile shared 2905 4 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
