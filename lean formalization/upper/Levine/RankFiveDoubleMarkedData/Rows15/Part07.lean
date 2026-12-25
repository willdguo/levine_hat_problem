import Levine.RankFiveDoubleMarkedPacked

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p471 : Holds accept 471 508 := @tile accept 471 37 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
