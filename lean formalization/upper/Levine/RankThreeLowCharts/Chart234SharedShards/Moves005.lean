import Levine.RankThreeLowCharts.Chart234SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart234
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 46166 46198 :=
  @SpaceCensus.CensusTable.tile moveAndRange 46166 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 46198 46230 :=
  @SpaceCensus.CensusTable.tile moveAndRange 46198 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 46166 46230 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart234
