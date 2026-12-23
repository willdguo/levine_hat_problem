import Levine.RankThreeLowCharts.Chart516SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart516
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 81213 81245 :=
  @SpaceCensus.CensusTable.tile moveAndRange 81213 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 81245 81277 :=
  @SpaceCensus.CensusTable.tile moveAndRange 81245 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 81213 81277 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart516
