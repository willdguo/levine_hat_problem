import Levine.RankThreeLowCharts.Chart264SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart264
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 54212 54244 :=
  @SpaceCensus.CensusTable.tile moveAndRange 54212 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 54244 54276 :=
  @SpaceCensus.CensusTable.tile moveAndRange 54244 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 54212 54276 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart264
