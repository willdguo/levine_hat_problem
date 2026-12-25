import Levine.RankFiveDoubleMarkedPacked

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1149 : Holds accept 1149 1158 := @tile accept 1149 9 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
