import Levine.RankThreeLowCharts.Chart790SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart790
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 96405 96437 :=
  @SpaceCensus.CensusTable.tile moveAndRange 96405 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 96437 96469 :=
  @SpaceCensus.CensusTable.tile moveAndRange 96437 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 96405 96469 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart790
