import Levine.RankThreeLowCharts.Chart95SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart95
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 32463 32495 :=
  @SpaceCensus.CensusTable.tile moveAndRange 32463 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 32495 32527 :=
  @SpaceCensus.CensusTable.tile moveAndRange 32495 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 32463 32527 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart95
