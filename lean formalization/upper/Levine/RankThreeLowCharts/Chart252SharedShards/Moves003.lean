import Levine.RankThreeLowCharts.Chart252SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart252
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 50634 50666 :=
  @SpaceCensus.CensusTable.tile moveAndRange 50634 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 50666 50698 :=
  @SpaceCensus.CensusTable.tile moveAndRange 50666 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 50634 50698 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart252
