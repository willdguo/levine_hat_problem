import Levine.RankThreeLowCharts.Chart260SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart260
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 51328 51360 :=
  @SpaceCensus.CensusTable.tile moveAndRange 51328 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 51360 51392 :=
  @SpaceCensus.CensusTable.tile moveAndRange 51360 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 51328 51392 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart260
