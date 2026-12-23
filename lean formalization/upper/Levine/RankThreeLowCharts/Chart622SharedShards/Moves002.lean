import Levine.RankThreeLowCharts.Chart622SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart622
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 86591 86623 :=
  @SpaceCensus.CensusTable.tile moveAndRange 86591 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 86623 86655 :=
  @SpaceCensus.CensusTable.tile moveAndRange 86623 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 86591 86655 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart622
