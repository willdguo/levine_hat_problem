import Levine.RankThreeLowCharts.Chart260SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart260
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 51584 51616 :=
  @SpaceCensus.CensusTable.tile moveAndRange 51584 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 51616 51648 :=
  @SpaceCensus.CensusTable.tile moveAndRange 51616 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 51584 51648 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart260
