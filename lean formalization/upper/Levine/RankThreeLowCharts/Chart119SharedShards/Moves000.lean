import Levine.RankThreeLowCharts.Chart119SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart119
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 37573 37605 :=
  @SpaceCensus.CensusTable.tile moveAndRange 37573 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 37605 37631 :=
  @SpaceCensus.CensusTable.tile moveAndRange 37605 26 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 37573 37631 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart119
