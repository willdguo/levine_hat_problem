import Levine.RankThreeLowCharts.Chart470SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart470
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 75659 75691 :=
  @SpaceCensus.CensusTable.tile moveAndRange 75659 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 75691 75723 :=
  @SpaceCensus.CensusTable.tile moveAndRange 75691 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 75659 75723 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart470
