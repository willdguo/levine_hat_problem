import Levine.RankThreeLowCharts.Chart234SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart234
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 45910 45942 :=
  @SpaceCensus.CensusTable.tile moveAndRange 45910 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 45942 45974 :=
  @SpaceCensus.CensusTable.tile moveAndRange 45942 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 45910 45974 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart234
