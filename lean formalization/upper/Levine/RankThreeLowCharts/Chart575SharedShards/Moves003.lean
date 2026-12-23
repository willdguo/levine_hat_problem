import Levine.RankThreeLowCharts.Chart575SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart575
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 85394 85426 :=
  @SpaceCensus.CensusTable.tile moveAndRange 85394 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 85426 85458 :=
  @SpaceCensus.CensusTable.tile moveAndRange 85426 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 85394 85458 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart575
