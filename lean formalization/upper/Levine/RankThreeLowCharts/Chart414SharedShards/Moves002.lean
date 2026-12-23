import Levine.RankThreeLowCharts.Chart414SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart414
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 67575 67603 :=
  @SpaceCensus.CensusTable.tile moveAndRange 67575 28 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 67575 67603 :=
  tile2_0

end Levine.RankThreeLowCharts.Chart414
