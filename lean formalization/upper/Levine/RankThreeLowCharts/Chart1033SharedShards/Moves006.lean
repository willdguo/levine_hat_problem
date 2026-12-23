import Levine.RankThreeLowCharts.Chart1033SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1033
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds moveAndRange 105223 105255 :=
  @SpaceCensus.CensusTable.tile moveAndRange 105223 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 105255 105287 :=
  @SpaceCensus.CensusTable.tile moveAndRange 105255 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 105223 105287 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

end Levine.RankThreeLowCharts.Chart1033
