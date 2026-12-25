import Levine.RankFiveDoubleMarkedPacked

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p709 : Holds accept 709 735 := @tile accept 709 26 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
