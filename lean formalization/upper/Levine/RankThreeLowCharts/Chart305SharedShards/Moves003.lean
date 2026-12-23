import Levine.RankThreeLowCharts.Chart305SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart305
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 59495 59527 :=
  @SpaceCensus.CensusTable.tile moveAndRange 59495 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 59527 59559 :=
  @SpaceCensus.CensusTable.tile moveAndRange 59527 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 59495 59559 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart305
