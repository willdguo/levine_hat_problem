import Levine.RankFiveDoubleMarkedPacked

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p308 : Holds accept 308 337 := @tile accept 308 29 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
