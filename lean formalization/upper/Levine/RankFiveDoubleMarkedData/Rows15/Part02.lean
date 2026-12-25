import Levine.RankFiveDoubleMarkedPacked

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p337 : Holds accept 337 358 := @tile accept 337 21 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
