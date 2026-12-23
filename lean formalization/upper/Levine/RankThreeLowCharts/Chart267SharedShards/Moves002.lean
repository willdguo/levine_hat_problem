import Levine.RankThreeLowCharts.Chart267SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart267
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 56299 56331 :=
  @SpaceCensus.CensusTable.tile moveAndRange 56299 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 56331 56363 :=
  @SpaceCensus.CensusTable.tile moveAndRange 56331 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 56299 56363 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart267
