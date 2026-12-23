import Levine.RankThreeLowCharts.Chart241SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart241
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile13_0 : Holds moveAndRange 49538 49570 :=
  @SpaceCensus.CensusTable.tile moveAndRange 49538 32 (by kernel_check_true)

private theorem tile13_1 : Holds moveAndRange 49570 49602 :=
  @SpaceCensus.CensusTable.tile moveAndRange 49570 32 (by kernel_check_true)

theorem movesRange13 : Holds moveAndRange 49538 49602 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

end Levine.RankThreeLowCharts.Chart241
