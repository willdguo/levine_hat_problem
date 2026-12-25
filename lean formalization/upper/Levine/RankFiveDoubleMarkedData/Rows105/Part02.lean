import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p2005 : Holds cached 2005 2009 := @tile cached 2005 4 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
