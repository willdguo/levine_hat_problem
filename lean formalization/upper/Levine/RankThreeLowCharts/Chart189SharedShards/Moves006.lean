import Levine.RankThreeLowCharts.Chart189SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart189
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds moveAndRange 43562 43581 :=
  @SpaceCensus.CensusTable.tile moveAndRange 43562 19 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 43562 43581 :=
  tile6_0

end Levine.RankThreeLowCharts.Chart189
