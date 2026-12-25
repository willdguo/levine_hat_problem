import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p4042 : Holds shared 4042 4349 := @tile shared 4042 307 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
