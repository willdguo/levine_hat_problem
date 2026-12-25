import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p2010 : Holds cached 2010 2015 := @tile cached 2010 5 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
