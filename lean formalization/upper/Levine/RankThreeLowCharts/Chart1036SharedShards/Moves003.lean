import Levine.RankThreeLowCharts.Chart1036SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1036
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 105759 105791 :=
  @SpaceCensus.CensusTable.tile moveAndRange 105759 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 105791 105823 :=
  @SpaceCensus.CensusTable.tile moveAndRange 105791 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 105759 105823 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart1036
