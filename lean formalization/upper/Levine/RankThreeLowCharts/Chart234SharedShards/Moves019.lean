import Levine.RankThreeLowCharts.Chart234SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart234
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile19_0 : Holds moveAndRange 47062 47094 :=
  @SpaceCensus.CensusTable.tile moveAndRange 47062 32 (by kernel_check_true)

private theorem tile19_1 : Holds moveAndRange 47094 47126 :=
  @SpaceCensus.CensusTable.tile moveAndRange 47094 32 (by kernel_check_true)

theorem movesRange19 : Holds moveAndRange 47062 47126 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

end Levine.RankThreeLowCharts.Chart234
