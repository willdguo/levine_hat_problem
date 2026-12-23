import Levine.RankThreeLowCharts.Chart235SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart235
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 47615 47647 :=
  @SpaceCensus.CensusTable.tile moveAndRange 47615 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 47647 47679 :=
  @SpaceCensus.CensusTable.tile moveAndRange 47647 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 47615 47679 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart235
