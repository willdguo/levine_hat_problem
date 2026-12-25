import Levine.RankFiveDoubleMarkedPacked

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p974 : Holds accept 974 980 := @tile accept 974 6 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
