import Levine.RankFiveDoubleMarkedPacked

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1181 : Holds accept 1181 1182 := @tile accept 1181 1 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
