import Levine.RankThreeLowCharts.Chart622SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart622
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 86655 86687 :=
  @SpaceCensus.CensusTable.tile moveAndRange 86655 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 86687 86719 :=
  @SpaceCensus.CensusTable.tile moveAndRange 86687 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 86655 86719 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart622
