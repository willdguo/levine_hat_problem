import Levine.RankThreeLowCharts.Chart1033SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1033
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile7_0 : Holds moveAndRange 105287 105319 :=
  @SpaceCensus.CensusTable.tile moveAndRange 105287 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 105319 105351 :=
  @SpaceCensus.CensusTable.tile moveAndRange 105319 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 105287 105351 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart1033
