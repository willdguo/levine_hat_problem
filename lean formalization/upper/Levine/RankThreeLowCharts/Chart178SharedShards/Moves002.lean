import Levine.RankThreeLowCharts.Chart178SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart178
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 41651 41683 :=
  @SpaceCensus.CensusTable.tile moveAndRange 41651 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 41683 41715 :=
  @SpaceCensus.CensusTable.tile moveAndRange 41683 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 41651 41715 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart178
