import Levine.RankThreeLowCharts.Chart234SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart234
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 46102 46134 :=
  @SpaceCensus.CensusTable.tile moveAndRange 46102 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 46134 46166 :=
  @SpaceCensus.CensusTable.tile moveAndRange 46134 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 46102 46166 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart234
