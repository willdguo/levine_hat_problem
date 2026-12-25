import Levine.RankFiveDoubleMarkedPacked

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1192 : Holds accept 1192 1302 := @tile accept 1192 110 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
