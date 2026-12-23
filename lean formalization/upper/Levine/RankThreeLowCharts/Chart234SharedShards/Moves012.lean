import Levine.RankThreeLowCharts.Chart234SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart234
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds moveAndRange 46614 46646 :=
  @SpaceCensus.CensusTable.tile moveAndRange 46614 32 (by kernel_check_true)

private theorem tile12_1 : Holds moveAndRange 46646 46678 :=
  @SpaceCensus.CensusTable.tile moveAndRange 46646 32 (by kernel_check_true)

theorem movesRange12 : Holds moveAndRange 46614 46678 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

end Levine.RankThreeLowCharts.Chart234
