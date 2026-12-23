import Levine.RankThreeLowCharts.Chart234SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart234
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds moveAndRange 46422 46454 :=
  @SpaceCensus.CensusTable.tile moveAndRange 46422 32 (by kernel_check_true)

private theorem tile9_1 : Holds moveAndRange 46454 46486 :=
  @SpaceCensus.CensusTable.tile moveAndRange 46454 32 (by kernel_check_true)

theorem movesRange9 : Holds moveAndRange 46422 46486 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

end Levine.RankThreeLowCharts.Chart234
