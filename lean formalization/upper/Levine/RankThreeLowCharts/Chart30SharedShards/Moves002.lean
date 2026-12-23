import Levine.RankThreeLowCharts.Chart30SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart30
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 17454 17486 :=
  @SpaceCensus.CensusTable.tile moveAndRange 17454 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 17486 17518 :=
  @SpaceCensus.CensusTable.tile moveAndRange 17486 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 17454 17518 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart30
