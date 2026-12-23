import Levine.RankThreeLowCharts.Chart234SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart234
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 45974 46006 :=
  @SpaceCensus.CensusTable.tile moveAndRange 45974 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 46006 46038 :=
  @SpaceCensus.CensusTable.tile moveAndRange 46006 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 45974 46038 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart234
