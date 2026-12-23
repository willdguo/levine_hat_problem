import Levine.RankThreeLowCharts.Chart234SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart234
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile13_0 : Holds moveAndRange 46678 46710 :=
  @SpaceCensus.CensusTable.tile moveAndRange 46678 32 (by kernel_check_true)

private theorem tile13_1 : Holds moveAndRange 46710 46742 :=
  @SpaceCensus.CensusTable.tile moveAndRange 46710 32 (by kernel_check_true)

theorem movesRange13 : Holds moveAndRange 46678 46742 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

end Levine.RankThreeLowCharts.Chart234
