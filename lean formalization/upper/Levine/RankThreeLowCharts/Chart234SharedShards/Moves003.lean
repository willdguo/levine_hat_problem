import Levine.RankThreeLowCharts.Chart234SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart234
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 46038 46070 :=
  @SpaceCensus.CensusTable.tile moveAndRange 46038 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 46070 46102 :=
  @SpaceCensus.CensusTable.tile moveAndRange 46070 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 46038 46102 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart234
