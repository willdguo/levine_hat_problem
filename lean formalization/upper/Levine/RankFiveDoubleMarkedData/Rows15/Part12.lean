import Levine.RankFiveDoubleMarkedPacked

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p526 : Holds accept 526 528 := @tile accept 526 2 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
