import Levine.RankThreeLowCharts.Chart263SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart263
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 53430 53462 :=
  @SpaceCensus.CensusTable.tile moveAndRange 53430 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 53462 53494 :=
  @SpaceCensus.CensusTable.tile moveAndRange 53462 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 53430 53494 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart263
