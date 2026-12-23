import Levine.RankThreeLowCharts.Chart369SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart369
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 63510 63542 :=
  @SpaceCensus.CensusTable.tile moveAndRange 63510 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 63542 63574 :=
  @SpaceCensus.CensusTable.tile moveAndRange 63542 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 63510 63574 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart369
