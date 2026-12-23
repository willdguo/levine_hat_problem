import Levine.RankThreeLowCharts.Chart424SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart424
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 67603 67635 :=
  @SpaceCensus.CensusTable.tile moveAndRange 67603 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 67635 67667 :=
  @SpaceCensus.CensusTable.tile moveAndRange 67635 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 67603 67667 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart424
