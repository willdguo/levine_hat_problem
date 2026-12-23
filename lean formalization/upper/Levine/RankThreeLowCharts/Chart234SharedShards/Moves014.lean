import Levine.RankThreeLowCharts.Chart234SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart234
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile14_0 : Holds moveAndRange 46742 46774 :=
  @SpaceCensus.CensusTable.tile moveAndRange 46742 32 (by kernel_check_true)

private theorem tile14_1 : Holds moveAndRange 46774 46806 :=
  @SpaceCensus.CensusTable.tile moveAndRange 46774 32 (by kernel_check_true)

theorem movesRange14 : Holds moveAndRange 46742 46806 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart234
