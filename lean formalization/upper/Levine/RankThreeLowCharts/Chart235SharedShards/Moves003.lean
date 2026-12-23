import Levine.RankThreeLowCharts.Chart235SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart235
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 47487 47519 :=
  @SpaceCensus.CensusTable.tile moveAndRange 47487 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 47519 47551 :=
  @SpaceCensus.CensusTable.tile moveAndRange 47519 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 47487 47551 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart235
