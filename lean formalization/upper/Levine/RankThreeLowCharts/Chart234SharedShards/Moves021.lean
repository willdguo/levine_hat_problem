import Levine.RankThreeLowCharts.Chart234SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart234
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds moveAndRange 47190 47222 :=
  @SpaceCensus.CensusTable.tile moveAndRange 47190 32 (by kernel_check_true)

private theorem tile21_1 : Holds moveAndRange 47222 47254 :=
  @SpaceCensus.CensusTable.tile moveAndRange 47222 32 (by kernel_check_true)

theorem movesRange21 : Holds moveAndRange 47190 47254 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

end Levine.RankThreeLowCharts.Chart234
