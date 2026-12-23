import Levine.RankThreeLowCharts.Chart234SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart234
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds moveAndRange 46806 46838 :=
  @SpaceCensus.CensusTable.tile moveAndRange 46806 32 (by kernel_check_true)

private theorem tile15_1 : Holds moveAndRange 46838 46870 :=
  @SpaceCensus.CensusTable.tile moveAndRange 46838 32 (by kernel_check_true)

theorem movesRange15 : Holds moveAndRange 46806 46870 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

end Levine.RankThreeLowCharts.Chart234
