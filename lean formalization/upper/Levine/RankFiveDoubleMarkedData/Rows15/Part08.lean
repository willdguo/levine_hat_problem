import Levine.RankFiveDoubleMarkedPacked

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p508 : Holds accept 508 516 := @tile accept 508 8 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
