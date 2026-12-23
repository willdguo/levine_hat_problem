import Levine.RankThreeLowCharts.Chart241SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart241
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile14_0 : Holds moveAndRange 49602 49634 :=
  @SpaceCensus.CensusTable.tile moveAndRange 49602 32 (by kernel_check_true)

private theorem tile14_1 : Holds moveAndRange 49634 49666 :=
  @SpaceCensus.CensusTable.tile moveAndRange 49634 32 (by kernel_check_true)

theorem movesRange14 : Holds moveAndRange 49602 49666 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart241
