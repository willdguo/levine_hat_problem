import Levine.RankThreeLowCharts.Chart470SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart470
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 75595 75627 :=
  @SpaceCensus.CensusTable.tile moveAndRange 75595 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 75627 75659 :=
  @SpaceCensus.CensusTable.tile moveAndRange 75627 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 75595 75659 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart470
