import Levine.RankFiveDoubleMarkedPacked

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1069 : Holds accept 1069 1093 := @tile accept 1069 24 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
