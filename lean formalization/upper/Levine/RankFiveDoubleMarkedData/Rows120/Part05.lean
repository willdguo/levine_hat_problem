import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem p2517 : Holds shared 2517 2549 := @tile shared 2517 32 (by kernel_check_true)

end Levine.RankFiveDoubleMarked
