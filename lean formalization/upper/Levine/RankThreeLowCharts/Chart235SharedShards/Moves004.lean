import Levine.RankThreeLowCharts.Chart235SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart235
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 47551 47583 :=
  @SpaceCensus.CensusTable.tile moveAndRange 47551 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 47583 47615 :=
  @SpaceCensus.CensusTable.tile moveAndRange 47583 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 47551 47615 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart235
