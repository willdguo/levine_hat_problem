import Levine.RankThreeLowCharts.Chart450SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart450
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 73484 73516 :=
  @SpaceCensus.CensusTable.tile moveAndRange 73484 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 73516 73548 :=
  @SpaceCensus.CensusTable.tile moveAndRange 73516 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 73484 73548 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart450
