import Levine.RankFiveDoubleMarkedPacked

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1302 : Holds accept 1302 1303 := @tile accept 1302 1 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
