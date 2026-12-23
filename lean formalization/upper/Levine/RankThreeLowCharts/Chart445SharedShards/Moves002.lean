import Levine.RankThreeLowCharts.Chart445SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart445
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 73107 73139 :=
  @SpaceCensus.CensusTable.tile moveAndRange 73107 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 73139 73171 :=
  @SpaceCensus.CensusTable.tile moveAndRange 73139 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 73107 73171 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart445
