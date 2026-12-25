import Levine.RankFiveDoubleMarkedPacked

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p566 : Holds accept 566 579 := @tile accept 566 13 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
