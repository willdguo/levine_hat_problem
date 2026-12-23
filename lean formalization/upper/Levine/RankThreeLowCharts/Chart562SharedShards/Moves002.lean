import Levine.RankThreeLowCharts.Chart562SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart562
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 84325 84354 :=
  @SpaceCensus.CensusTable.tile moveAndRange 84325 29 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 84325 84354 :=
  tile2_0

end Levine.RankThreeLowCharts.Chart562
