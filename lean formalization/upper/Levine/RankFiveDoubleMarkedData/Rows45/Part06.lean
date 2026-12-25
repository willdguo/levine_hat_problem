import Levine.RankFiveDoubleMarkedPacked

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1162 : Holds accept 1162 1168 := @tile accept 1162 6 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
