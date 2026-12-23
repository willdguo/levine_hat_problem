import Levine.RankThreeLowCharts.Chart234SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart234
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 46358 46390 :=
  @SpaceCensus.CensusTable.tile moveAndRange 46358 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 46390 46422 :=
  @SpaceCensus.CensusTable.tile moveAndRange 46390 32 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 46358 46422 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart234
