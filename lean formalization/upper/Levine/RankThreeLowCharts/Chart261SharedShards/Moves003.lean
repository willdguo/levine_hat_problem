import Levine.RankThreeLowCharts.Chart261SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart261
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 52110 52142 :=
  @SpaceCensus.CensusTable.tile moveAndRange 52110 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 52142 52174 :=
  @SpaceCensus.CensusTable.tile moveAndRange 52142 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 52110 52174 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart261
