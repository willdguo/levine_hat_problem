import Levine.RankFiveDoubleMarkedPacked

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p528 : Holds accept 528 566 := @tile accept 528 38 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
