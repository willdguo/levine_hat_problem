import Levine.RankThreeLowCharts.Chart284SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart284
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 57057 57089 :=
  @SpaceCensus.CensusTable.tile moveAndRange 57057 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 57089 57121 :=
  @SpaceCensus.CensusTable.tile moveAndRange 57089 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 57057 57121 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart284
