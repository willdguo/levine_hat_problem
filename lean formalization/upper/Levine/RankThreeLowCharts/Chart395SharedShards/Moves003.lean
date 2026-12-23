import Levine.RankThreeLowCharts.Chart395SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart395
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 66570 66602 :=
  @SpaceCensus.CensusTable.tile moveAndRange 66570 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 66602 66634 :=
  @SpaceCensus.CensusTable.tile moveAndRange 66602 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 66570 66634 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart395
