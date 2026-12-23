import Levine.RankThreeLowCharts.Chart1036SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1036
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds moveAndRange 106527 106559 :=
  @SpaceCensus.CensusTable.tile moveAndRange 106527 32 (by kernel_check_true)

private theorem tile15_1 : Holds moveAndRange 106559 106591 :=
  @SpaceCensus.CensusTable.tile moveAndRange 106559 32 (by kernel_check_true)

theorem movesRange15 : Holds moveAndRange 106527 106591 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

end Levine.RankThreeLowCharts.Chart1036
