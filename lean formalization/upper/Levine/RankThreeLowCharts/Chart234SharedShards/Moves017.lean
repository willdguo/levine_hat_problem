import Levine.RankThreeLowCharts.Chart234SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart234
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile17_0 : Holds moveAndRange 46934 46966 :=
  @SpaceCensus.CensusTable.tile moveAndRange 46934 32 (by kernel_check_true)

private theorem tile17_1 : Holds moveAndRange 46966 46998 :=
  @SpaceCensus.CensusTable.tile moveAndRange 46966 32 (by kernel_check_true)

theorem movesRange17 : Holds moveAndRange 46934 46998 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart234
