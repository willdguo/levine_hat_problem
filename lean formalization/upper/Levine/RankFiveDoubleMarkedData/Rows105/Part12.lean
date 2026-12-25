import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p2320 : Holds cached 2320 2321 := @tile cached 2320 1 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
