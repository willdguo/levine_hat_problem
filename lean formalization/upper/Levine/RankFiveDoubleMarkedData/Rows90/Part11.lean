import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1896 : Holds cached 1896 1904 := @tile cached 1896 8 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
