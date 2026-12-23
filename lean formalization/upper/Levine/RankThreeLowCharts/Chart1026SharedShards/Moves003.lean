import Levine.RankThreeLowCharts.Chart1026SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1026
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 104542 104574 :=
  @SpaceCensus.CensusTable.tile moveAndRange 104542 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 104574 104606 :=
  @SpaceCensus.CensusTable.tile moveAndRange 104574 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 104542 104606 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart1026
