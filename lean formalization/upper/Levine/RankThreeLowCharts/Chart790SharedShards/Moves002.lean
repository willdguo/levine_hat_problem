import Levine.RankThreeLowCharts.Chart790SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart790
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 96533 96565 :=
  @SpaceCensus.CensusTable.tile moveAndRange 96533 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 96565 96597 :=
  @SpaceCensus.CensusTable.tile moveAndRange 96565 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 96533 96597 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart790
