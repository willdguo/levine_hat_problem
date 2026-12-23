import Levine.RankThreeLowCharts.Chart1075SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1075
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 108463 108495 :=
  @SpaceCensus.CensusTable.tile moveAndRange 108463 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 108495 108527 :=
  @SpaceCensus.CensusTable.tile moveAndRange 108495 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 108463 108527 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart1075
