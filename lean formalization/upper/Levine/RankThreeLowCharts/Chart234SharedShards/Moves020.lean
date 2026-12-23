import Levine.RankThreeLowCharts.Chart234SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart234
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile20_0 : Holds moveAndRange 47126 47158 :=
  @SpaceCensus.CensusTable.tile moveAndRange 47126 32 (by kernel_check_true)

private theorem tile20_1 : Holds moveAndRange 47158 47190 :=
  @SpaceCensus.CensusTable.tile moveAndRange 47158 32 (by kernel_check_true)

theorem movesRange20 : Holds moveAndRange 47126 47190 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart234
