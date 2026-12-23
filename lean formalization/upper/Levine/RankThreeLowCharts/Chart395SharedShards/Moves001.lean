import Levine.RankThreeLowCharts.Chart395SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart395
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 66442 66474 :=
  @SpaceCensus.CensusTable.tile moveAndRange 66442 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 66474 66506 :=
  @SpaceCensus.CensusTable.tile moveAndRange 66474 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 66442 66506 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart395
