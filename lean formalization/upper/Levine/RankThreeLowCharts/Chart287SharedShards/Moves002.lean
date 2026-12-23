import Levine.RankThreeLowCharts.Chart287SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart287
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 58001 58033 :=
  @SpaceCensus.CensusTable.tile moveAndRange 58001 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 58033 58065 :=
  @SpaceCensus.CensusTable.tile moveAndRange 58033 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 58001 58065 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart287
