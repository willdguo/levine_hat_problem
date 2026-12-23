import Levine.RankThreeLowCharts.Chart234SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart234
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds moveAndRange 46998 47030 :=
  @SpaceCensus.CensusTable.tile moveAndRange 46998 32 (by kernel_check_true)

private theorem tile18_1 : Holds moveAndRange 47030 47062 :=
  @SpaceCensus.CensusTable.tile moveAndRange 47030 32 (by kernel_check_true)

theorem movesRange18 : Holds moveAndRange 46998 47062 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

end Levine.RankThreeLowCharts.Chart234
