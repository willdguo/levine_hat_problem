import Levine.RankThreeLowCharts.Chart252SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart252
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 50570 50602 :=
  @SpaceCensus.CensusTable.tile moveAndRange 50570 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 50602 50634 :=
  @SpaceCensus.CensusTable.tile moveAndRange 50602 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 50570 50634 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart252
