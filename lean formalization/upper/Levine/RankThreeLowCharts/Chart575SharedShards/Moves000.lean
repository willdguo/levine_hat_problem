import Levine.RankThreeLowCharts.Chart575SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart575
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 85202 85234 :=
  @SpaceCensus.CensusTable.tile moveAndRange 85202 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 85234 85266 :=
  @SpaceCensus.CensusTable.tile moveAndRange 85234 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 85202 85266 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart575
