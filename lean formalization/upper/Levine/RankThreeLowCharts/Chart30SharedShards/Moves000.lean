import Levine.RankThreeLowCharts.Chart30SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart30
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 17326 17358 :=
  @SpaceCensus.CensusTable.tile moveAndRange 17326 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 17358 17390 :=
  @SpaceCensus.CensusTable.tile moveAndRange 17358 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 17326 17390 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart30
