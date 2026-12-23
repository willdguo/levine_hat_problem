import Levine.RankThreeLowCharts.Chart14SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart14
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 13508 13540 :=
  @SpaceCensus.CensusTable.tile moveAndRange 13508 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 13540 13572 :=
  @SpaceCensus.CensusTable.tile moveAndRange 13540 32 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 13508 13572 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart14
