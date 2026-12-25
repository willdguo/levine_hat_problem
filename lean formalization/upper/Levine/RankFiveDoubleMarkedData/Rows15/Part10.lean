import Levine.RankFiveDoubleMarkedPacked

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p523 : Holds accept 523 525 := @tile accept 523 2 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
