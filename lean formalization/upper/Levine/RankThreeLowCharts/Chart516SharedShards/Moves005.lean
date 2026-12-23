import Levine.RankThreeLowCharts.Chart516SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart516
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 81277 81309 :=
  @SpaceCensus.CensusTable.tile moveAndRange 81277 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 81309 81341 :=
  @SpaceCensus.CensusTable.tile moveAndRange 81309 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 81277 81341 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart516
