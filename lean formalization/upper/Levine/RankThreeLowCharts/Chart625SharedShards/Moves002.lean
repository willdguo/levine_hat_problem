import Levine.RankThreeLowCharts.Chart625SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart625
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 87349 87381 :=
  @SpaceCensus.CensusTable.tile moveAndRange 87349 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 87381 87413 :=
  @SpaceCensus.CensusTable.tile moveAndRange 87381 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 87349 87413 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart625
