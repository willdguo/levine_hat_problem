import Levine.RankThreeLowCharts.Chart235SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart235
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 47423 47455 :=
  @SpaceCensus.CensusTable.tile moveAndRange 47423 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 47455 47487 :=
  @SpaceCensus.CensusTable.tile moveAndRange 47455 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 47423 47487 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart235
