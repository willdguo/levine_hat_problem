import Levine.RankFiveDoubleMarkedPacked

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p358 : Holds accept 358 368 := @tile accept 358 10 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
