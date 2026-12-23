import Levine.RankThreeLowCharts.Chart20SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart20
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile10_0 : Holds moveAndRange 14602 14634 :=
  @SpaceCensus.CensusTable.tile moveAndRange 14602 32 (by kernel_check_true)

private theorem tile10_1 : Holds moveAndRange 14634 14666 :=
  @SpaceCensus.CensusTable.tile moveAndRange 14634 32 (by kernel_check_true)

theorem movesRange10 : Holds moveAndRange 14602 14666 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

end Levine.RankThreeLowCharts.Chart20
