import Levine.RankThreeLowCharts.Chart441SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart441
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 72375 72407 :=
  @SpaceCensus.CensusTable.tile moveAndRange 72375 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 72407 72439 :=
  @SpaceCensus.CensusTable.tile moveAndRange 72407 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 72375 72439 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart441
