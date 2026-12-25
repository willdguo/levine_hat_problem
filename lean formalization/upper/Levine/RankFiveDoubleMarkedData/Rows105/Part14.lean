import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p2353 : Holds cached 2353 2439 := @tile cached 2353 86 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
