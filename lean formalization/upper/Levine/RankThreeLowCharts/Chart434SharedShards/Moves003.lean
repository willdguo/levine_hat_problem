import Levine.RankThreeLowCharts.Chart434SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart434
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 69218 69250 :=
  @SpaceCensus.CensusTable.tile moveAndRange 69218 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 69250 69282 :=
  @SpaceCensus.CensusTable.tile moveAndRange 69250 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 69218 69282 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart434
