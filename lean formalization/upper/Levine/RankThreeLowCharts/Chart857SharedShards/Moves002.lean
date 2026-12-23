import Levine.RankThreeLowCharts.Chart857SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart857
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 99659 99683 :=
  @SpaceCensus.CensusTable.tile moveAndRange 99659 24 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 99659 99683 :=
  tile2_0

end Levine.RankThreeLowCharts.Chart857
