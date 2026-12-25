import Levine.RankFiveDoubleMarkedPacked

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1093 : Holds accept 1093 1149 := @tile accept 1093 56 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
