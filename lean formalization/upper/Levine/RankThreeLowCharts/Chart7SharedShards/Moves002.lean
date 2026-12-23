import Levine.RankThreeLowCharts.Chart7SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart7
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 11378 11410 :=
  @SpaceCensus.CensusTable.tile moveAndRange 11378 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 11410 11442 :=
  @SpaceCensus.CensusTable.tile moveAndRange 11410 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 11378 11442 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart7
