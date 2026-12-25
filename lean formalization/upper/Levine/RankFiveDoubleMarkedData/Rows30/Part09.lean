import Levine.RankFiveDoubleMarkedPacked

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p843 : Holds accept 843 844 := @tile accept 843 1 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
