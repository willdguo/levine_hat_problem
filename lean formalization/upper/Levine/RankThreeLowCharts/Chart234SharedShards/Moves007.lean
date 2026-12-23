import Levine.RankThreeLowCharts.Chart234SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart234
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile7_0 : Holds moveAndRange 46294 46326 :=
  @SpaceCensus.CensusTable.tile moveAndRange 46294 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 46326 46358 :=
  @SpaceCensus.CensusTable.tile moveAndRange 46326 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 46294 46358 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart234
