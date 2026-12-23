import Levine.RankThreeLowCharts.Chart473SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart473
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 76316 76348 :=
  @SpaceCensus.CensusTable.tile moveAndRange 76316 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 76348 76380 :=
  @SpaceCensus.CensusTable.tile moveAndRange 76348 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 76316 76380 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart473
