import Levine.RankThreeLowCharts.Chart434SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart434
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 69154 69186 :=
  @SpaceCensus.CensusTable.tile moveAndRange 69154 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 69186 69218 :=
  @SpaceCensus.CensusTable.tile moveAndRange 69186 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 69154 69218 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart434
