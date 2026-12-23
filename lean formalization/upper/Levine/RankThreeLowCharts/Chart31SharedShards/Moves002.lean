import Levine.RankThreeLowCharts.Chart31SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart31
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 18336 18368 :=
  @SpaceCensus.CensusTable.tile moveAndRange 18336 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 18368 18400 :=
  @SpaceCensus.CensusTable.tile moveAndRange 18368 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 18336 18400 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart31
