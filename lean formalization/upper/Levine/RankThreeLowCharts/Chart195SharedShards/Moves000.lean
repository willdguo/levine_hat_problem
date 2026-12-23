import Levine.RankThreeLowCharts.Chart195SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart195
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 44135 44167 :=
  @SpaceCensus.CensusTable.tile moveAndRange 44135 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 44167 44199 :=
  @SpaceCensus.CensusTable.tile moveAndRange 44167 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 44135 44199 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart195
