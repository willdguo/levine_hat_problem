import Levine.RankThreeLowCharts.Chart369SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart369
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 63574 63606 :=
  @SpaceCensus.CensusTable.tile moveAndRange 63574 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 63606 63638 :=
  @SpaceCensus.CensusTable.tile moveAndRange 63606 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 63574 63638 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart369
