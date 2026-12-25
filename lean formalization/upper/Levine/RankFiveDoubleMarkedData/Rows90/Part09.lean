import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p1886 : Holds cached 1886 1890 := @tile cached 1886 4 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
