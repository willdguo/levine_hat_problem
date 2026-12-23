import Levine.RankThreeLowCharts.Chart707SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart707
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 91536 91568 :=
  @SpaceCensus.CensusTable.tile moveAndRange 91536 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 91568 91600 :=
  @SpaceCensus.CensusTable.tile moveAndRange 91568 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 91536 91600 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart707
