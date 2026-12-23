import Levine.RankThreeLowCharts.Chart264SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart264
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile14_0 : Holds moveAndRange 55108 55140 :=
  @SpaceCensus.CensusTable.tile moveAndRange 55108 32 (by kernel_check_true)

private theorem tile14_1 : Holds moveAndRange 55140 55172 :=
  @SpaceCensus.CensusTable.tile moveAndRange 55140 32 (by kernel_check_true)

theorem movesRange14 : Holds moveAndRange 55108 55172 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart264
