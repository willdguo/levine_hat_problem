import Levine.RankThreeLowCharts.Chart450SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart450
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 73420 73452 :=
  @SpaceCensus.CensusTable.tile moveAndRange 73420 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 73452 73484 :=
  @SpaceCensus.CensusTable.tile moveAndRange 73452 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 73420 73484 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart450
