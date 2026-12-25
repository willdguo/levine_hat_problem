import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p2321 : Holds cached 2321 2353 := @tile cached 2321 32 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
