import Levine.RankFiveDoubleMarkedPacked

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p369 : Holds accept 369 442 := @tile accept 369 73 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
