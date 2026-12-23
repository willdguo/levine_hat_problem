import Levine.RankThreeLowCharts.Chart189SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart189
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 43370 43402 :=
  @SpaceCensus.CensusTable.tile moveAndRange 43370 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 43402 43434 :=
  @SpaceCensus.CensusTable.tile moveAndRange 43402 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 43370 43434 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart189
