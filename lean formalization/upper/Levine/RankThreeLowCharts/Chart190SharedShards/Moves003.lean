import Levine.RankThreeLowCharts.Chart190SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart190
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 43773 43805 :=
  @SpaceCensus.CensusTable.tile moveAndRange 43773 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 43805 43837 :=
  @SpaceCensus.CensusTable.tile moveAndRange 43805 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 43773 43837 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart190
