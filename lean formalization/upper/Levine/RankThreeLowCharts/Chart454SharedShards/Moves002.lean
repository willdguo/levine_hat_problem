import Levine.RankThreeLowCharts.Chart454SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart454
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 73805 73837 :=
  @SpaceCensus.CensusTable.tile moveAndRange 73805 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 73837 73869 :=
  @SpaceCensus.CensusTable.tile moveAndRange 73837 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 73805 73869 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart454
