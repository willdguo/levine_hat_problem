import Levine.RankFiveDoubleMarkedPacked

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p967 : Holds accept 967 974 := @tile accept 967 7 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
