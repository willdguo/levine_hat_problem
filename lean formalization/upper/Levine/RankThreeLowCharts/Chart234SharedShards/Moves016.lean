import Levine.RankThreeLowCharts.Chart234SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart234
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile16_0 : Holds moveAndRange 46870 46902 :=
  @SpaceCensus.CensusTable.tile moveAndRange 46870 32 (by kernel_check_true)

private theorem tile16_1 : Holds moveAndRange 46902 46934 :=
  @SpaceCensus.CensusTable.tile moveAndRange 46902 32 (by kernel_check_true)

theorem movesRange16 : Holds moveAndRange 46870 46934 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

end Levine.RankThreeLowCharts.Chart234
