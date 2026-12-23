import Levine.RankThreeLowCharts.Chart234SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart234
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile11_0 : Holds moveAndRange 46550 46582 :=
  @SpaceCensus.CensusTable.tile moveAndRange 46550 32 (by kernel_check_true)

private theorem tile11_1 : Holds moveAndRange 46582 46614 :=
  @SpaceCensus.CensusTable.tile moveAndRange 46582 32 (by kernel_check_true)

theorem movesRange11 : Holds moveAndRange 46550 46614 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart234
