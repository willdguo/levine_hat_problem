import Levine.RankThreeLowCharts.Chart234SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart234
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile10_0 : Holds moveAndRange 46486 46518 :=
  @SpaceCensus.CensusTable.tile moveAndRange 46486 32 (by kernel_check_true)

private theorem tile10_1 : Holds moveAndRange 46518 46550 :=
  @SpaceCensus.CensusTable.tile moveAndRange 46518 32 (by kernel_check_true)

theorem movesRange10 : Holds moveAndRange 46486 46550 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

end Levine.RankThreeLowCharts.Chart234
