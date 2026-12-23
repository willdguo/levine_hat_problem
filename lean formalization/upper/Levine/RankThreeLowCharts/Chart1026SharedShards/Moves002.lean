import Levine.RankThreeLowCharts.Chart1026SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1026
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 104478 104510 :=
  @SpaceCensus.CensusTable.tile moveAndRange 104478 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 104510 104542 :=
  @SpaceCensus.CensusTable.tile moveAndRange 104510 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 104478 104542 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart1026
