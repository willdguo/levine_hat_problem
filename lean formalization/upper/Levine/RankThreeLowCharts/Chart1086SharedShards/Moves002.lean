import Levine.RankThreeLowCharts.Chart1086SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1086
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 108887 108919 :=
  @SpaceCensus.CensusTable.tile moveAndRange 108887 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 108919 108951 :=
  @SpaceCensus.CensusTable.tile moveAndRange 108919 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 108887 108951 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart1086
