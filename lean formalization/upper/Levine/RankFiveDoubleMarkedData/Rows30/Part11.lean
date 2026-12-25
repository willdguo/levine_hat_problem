import Levine.RankFiveDoubleMarkedPacked

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p851 : Holds accept 851 854 := @tile accept 851 3 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
