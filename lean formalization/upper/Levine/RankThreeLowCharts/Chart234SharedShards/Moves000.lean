import Levine.RankThreeLowCharts.Chart234SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart234
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 45846 45878 :=
  @SpaceCensus.CensusTable.tile moveAndRange 45846 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 45878 45910 :=
  @SpaceCensus.CensusTable.tile moveAndRange 45878 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 45846 45910 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart234
