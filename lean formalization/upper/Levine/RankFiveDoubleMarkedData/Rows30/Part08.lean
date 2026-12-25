import Levine.RankFiveDoubleMarkedPacked

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p810 : Holds accept 810 843 := @tile accept 810 33 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
