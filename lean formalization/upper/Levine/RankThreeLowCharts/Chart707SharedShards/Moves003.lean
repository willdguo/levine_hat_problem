import Levine.RankThreeLowCharts.Chart707SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart707
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 91728 91760 :=
  @SpaceCensus.CensusTable.tile moveAndRange 91728 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 91760 91792 :=
  @SpaceCensus.CensusTable.tile moveAndRange 91760 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 91728 91792 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart707
