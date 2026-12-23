import Levine.RankThreeLowCharts.Chart986SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart986
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 103108 103140 :=
  @SpaceCensus.CensusTable.tile moveAndRange 103108 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 103140 103172 :=
  @SpaceCensus.CensusTable.tile moveAndRange 103140 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 103108 103172 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart986
