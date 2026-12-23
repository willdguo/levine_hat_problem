import Levine.RankThreeLowCharts.Chart31SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart31
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 18400 18432 :=
  @SpaceCensus.CensusTable.tile moveAndRange 18400 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 18432 18464 :=
  @SpaceCensus.CensusTable.tile moveAndRange 18432 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 18400 18464 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart31
