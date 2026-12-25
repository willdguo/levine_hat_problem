import Levine.RankFiveDoubleMarkedPacked

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1159 : Holds accept 1159 1162 := @tile accept 1159 3 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
