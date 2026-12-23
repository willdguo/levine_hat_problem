import Levine.RankThreeLowCharts.Chart483SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart483
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 77419 77451 :=
  @SpaceCensus.CensusTable.tile moveAndRange 77419 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 77451 77483 :=
  @SpaceCensus.CensusTable.tile moveAndRange 77451 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 77419 77483 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart483
