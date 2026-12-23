import Levine.RankThreeLowCharts.Chart95SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart95
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds moveAndRange 32655 32687 :=
  @SpaceCensus.CensusTable.tile moveAndRange 32655 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 32687 32709 :=
  @SpaceCensus.CensusTable.tile moveAndRange 32687 22 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 32655 32709 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

end Levine.RankThreeLowCharts.Chart95
