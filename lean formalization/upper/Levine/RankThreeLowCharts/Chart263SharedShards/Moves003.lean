import Levine.RankThreeLowCharts.Chart263SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart263
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 53622 53654 :=
  @SpaceCensus.CensusTable.tile moveAndRange 53622 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 53654 53686 :=
  @SpaceCensus.CensusTable.tile moveAndRange 53654 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 53622 53686 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart263
