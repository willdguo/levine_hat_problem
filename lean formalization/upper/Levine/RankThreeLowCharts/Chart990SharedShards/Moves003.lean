import Levine.RankThreeLowCharts.Chart990SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart990
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 103476 103508 :=
  @SpaceCensus.CensusTable.tile moveAndRange 103476 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 103508 103540 :=
  @SpaceCensus.CensusTable.tile moveAndRange 103508 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 103476 103540 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart990
