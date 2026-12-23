import Levine.RankThreeLowCharts.Chart115SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart115
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile13_0 : Holds moveAndRange 37269 37301 :=
  @SpaceCensus.CensusTable.tile moveAndRange 37269 32 (by kernel_check_true)

private theorem tile13_1 : Holds moveAndRange 37301 37333 :=
  @SpaceCensus.CensusTable.tile moveAndRange 37301 32 (by kernel_check_true)

theorem movesRange13 : Holds moveAndRange 37269 37333 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

end Levine.RankThreeLowCharts.Chart115
