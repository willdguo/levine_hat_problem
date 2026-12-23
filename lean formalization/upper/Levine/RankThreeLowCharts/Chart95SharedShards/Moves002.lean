import Levine.RankThreeLowCharts.Chart95SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart95
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 32399 32431 :=
  @SpaceCensus.CensusTable.tile moveAndRange 32399 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 32431 32463 :=
  @SpaceCensus.CensusTable.tile moveAndRange 32431 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 32399 32463 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart95
