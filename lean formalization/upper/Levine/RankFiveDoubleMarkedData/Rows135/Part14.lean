import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p2909 : Holds shared 2909 2979 := @tile shared 2909 70 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
