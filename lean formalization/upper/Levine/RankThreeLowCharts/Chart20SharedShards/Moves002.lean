import Levine.RankThreeLowCharts.Chart20SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart20
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 14090 14122 :=
  @SpaceCensus.CensusTable.tile moveAndRange 14090 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 14122 14154 :=
  @SpaceCensus.CensusTable.tile moveAndRange 14122 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 14090 14154 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart20
