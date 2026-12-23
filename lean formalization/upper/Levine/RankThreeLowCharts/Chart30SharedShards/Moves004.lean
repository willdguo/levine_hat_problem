import Levine.RankThreeLowCharts.Chart30SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart30
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 17582 17614 :=
  @SpaceCensus.CensusTable.tile moveAndRange 17582 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 17614 17646 :=
  @SpaceCensus.CensusTable.tile moveAndRange 17614 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 17582 17646 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart30
