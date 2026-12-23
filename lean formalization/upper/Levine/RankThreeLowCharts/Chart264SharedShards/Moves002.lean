import Levine.RankThreeLowCharts.Chart264SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart264
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 54340 54372 :=
  @SpaceCensus.CensusTable.tile moveAndRange 54340 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 54372 54404 :=
  @SpaceCensus.CensusTable.tile moveAndRange 54372 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 54340 54404 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart264
