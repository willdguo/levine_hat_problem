import Levine.RankFiveDoubleMarkedPacked

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1186 : Holds accept 1186 1192 := @tile accept 1186 6 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
