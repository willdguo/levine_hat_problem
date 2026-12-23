import Levine.RankThreeLowCharts.Chart234SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart234
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile22_0 : Holds moveAndRange 47254 47286 :=
  @SpaceCensus.CensusTable.tile moveAndRange 47254 32 (by kernel_check_true)

private theorem tile22_1 : Holds moveAndRange 47286 47295 :=
  @SpaceCensus.CensusTable.tile moveAndRange 47286 9 (by kernel_check_true)

theorem movesRange22 : Holds moveAndRange 47254 47295 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

end Levine.RankThreeLowCharts.Chart234
