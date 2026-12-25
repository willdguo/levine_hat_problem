import Levine.RankFiveDoubleMarkedPacked

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p579 : Holds accept 579 580 := @tile accept 579 1 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
