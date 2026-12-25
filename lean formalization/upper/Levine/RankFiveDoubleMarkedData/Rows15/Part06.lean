import Levine.RankFiveDoubleMarkedPacked

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p442 : Holds accept 442 471 := @tile accept 442 29 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
