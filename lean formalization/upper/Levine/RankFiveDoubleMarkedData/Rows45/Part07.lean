import Levine.RankFiveDoubleMarkedPacked

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1168 : Holds accept 1168 1176 := @tile accept 1168 8 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
