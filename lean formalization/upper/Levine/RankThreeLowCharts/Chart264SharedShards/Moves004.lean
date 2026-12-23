import Levine.RankThreeLowCharts.Chart264SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart264
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 54468 54500 :=
  @SpaceCensus.CensusTable.tile moveAndRange 54468 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 54500 54532 :=
  @SpaceCensus.CensusTable.tile moveAndRange 54500 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 54468 54532 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart264
