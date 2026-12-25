import Levine.RankFiveDoubleMarkedPacked

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p980 : Holds accept 980 1069 := @tile accept 980 89 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
