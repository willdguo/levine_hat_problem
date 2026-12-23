import Levine.RankThreeLowCharts.Chart1033SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1033
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 105351 105383 :=
  @SpaceCensus.CensusTable.tile moveAndRange 105351 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 105383 105415 :=
  @SpaceCensus.CensusTable.tile moveAndRange 105383 32 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 105351 105415 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart1033
