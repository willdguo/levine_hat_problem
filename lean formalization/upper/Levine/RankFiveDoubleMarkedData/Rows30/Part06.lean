import Levine.RankFiveDoubleMarkedPacked

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p795 : Holds accept 795 804 := @tile accept 795 9 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
