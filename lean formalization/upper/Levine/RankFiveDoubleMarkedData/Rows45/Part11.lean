import Levine.RankFiveDoubleMarkedPacked

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1182 : Holds accept 1182 1186 := @tile accept 1182 4 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
