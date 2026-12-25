import Levine.RankFiveDoubleMarkedPacked

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p793 : Holds accept 793 795 := @tile accept 793 2 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
