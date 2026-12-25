import Levine.RankFiveDoubleMarkedPacked

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1176 : Holds accept 1176 1177 := @tile accept 1176 1 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
