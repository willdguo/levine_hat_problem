import Levine.RankThreeLowCharts.Chart189SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart189
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 43306 43338 :=
  @SpaceCensus.CensusTable.tile moveAndRange 43306 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 43338 43370 :=
  @SpaceCensus.CensusTable.tile moveAndRange 43338 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 43306 43370 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart189
