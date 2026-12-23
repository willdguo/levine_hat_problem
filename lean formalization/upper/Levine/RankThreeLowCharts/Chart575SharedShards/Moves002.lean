import Levine.RankThreeLowCharts.Chart575SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart575
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 85330 85362 :=
  @SpaceCensus.CensusTable.tile moveAndRange 85330 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 85362 85394 :=
  @SpaceCensus.CensusTable.tile moveAndRange 85362 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 85330 85394 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart575
