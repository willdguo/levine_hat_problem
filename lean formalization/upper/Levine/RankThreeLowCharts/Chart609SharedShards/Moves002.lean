import Levine.RankThreeLowCharts.Chart609SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart609
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 86354 86386 :=
  @SpaceCensus.CensusTable.tile moveAndRange 86354 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 86354 86386 :=
  tile2_0

end Levine.RankThreeLowCharts.Chart609
