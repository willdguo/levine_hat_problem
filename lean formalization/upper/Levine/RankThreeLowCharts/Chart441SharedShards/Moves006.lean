import Levine.RankThreeLowCharts.Chart441SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart441
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds moveAndRange 72759 72791 :=
  @SpaceCensus.CensusTable.tile moveAndRange 72759 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 72791 72823 :=
  @SpaceCensus.CensusTable.tile moveAndRange 72791 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 72759 72823 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

end Levine.RankThreeLowCharts.Chart441
