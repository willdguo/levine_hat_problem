import Levine.RankFiveDoubleMarkedPacked

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p854 : Holds accept 854 967 := @tile accept 854 113 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
