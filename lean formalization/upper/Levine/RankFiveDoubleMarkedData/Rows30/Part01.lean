import Levine.RankFiveDoubleMarkedPacked

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p580 : Holds accept 580 709 := @tile accept 580 129 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
