import Levine.RankThreeLowCharts.Chart516SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart516
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 81149 81181 :=
  @SpaceCensus.CensusTable.tile moveAndRange 81149 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 81181 81213 :=
  @SpaceCensus.CensusTable.tile moveAndRange 81181 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 81149 81213 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart516
