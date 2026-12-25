import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1890 : Holds cached 1890 1896 := @tile cached 1890 6 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
