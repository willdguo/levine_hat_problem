import Levine.RankThreeLowCharts.Chart625SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart625
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 87413 87445 :=
  @SpaceCensus.CensusTable.tile moveAndRange 87413 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 87445 87477 :=
  @SpaceCensus.CensusTable.tile moveAndRange 87445 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 87413 87477 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart625
