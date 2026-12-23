import Levine.RankThreeLowCharts.Chart811SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart811
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 98238 98270 :=
  @SpaceCensus.CensusTable.tile moveAndRange 98238 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 98270 98297 :=
  @SpaceCensus.CensusTable.tile moveAndRange 98270 27 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 98238 98297 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart811
