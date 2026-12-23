import Levine.RankThreeLowCharts.Chart1033SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1033
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 105031 105063 :=
  @SpaceCensus.CensusTable.tile moveAndRange 105031 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 105063 105095 :=
  @SpaceCensus.CensusTable.tile moveAndRange 105063 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 105031 105095 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart1033
