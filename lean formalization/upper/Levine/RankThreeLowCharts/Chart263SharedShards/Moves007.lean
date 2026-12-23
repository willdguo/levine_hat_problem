import Levine.RankThreeLowCharts.Chart263SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart263
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile7_0 : Holds moveAndRange 53878 53910 :=
  @SpaceCensus.CensusTable.tile moveAndRange 53878 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 53910 53942 :=
  @SpaceCensus.CensusTable.tile moveAndRange 53910 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 53878 53942 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart263
