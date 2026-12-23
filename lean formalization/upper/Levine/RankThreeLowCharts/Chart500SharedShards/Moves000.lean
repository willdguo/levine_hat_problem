import Levine.RankThreeLowCharts.Chart500SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart500
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 79166 79198 :=
  @SpaceCensus.CensusTable.tile moveAndRange 79166 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 79198 79230 :=
  @SpaceCensus.CensusTable.tile moveAndRange 79198 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 79166 79230 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart500
