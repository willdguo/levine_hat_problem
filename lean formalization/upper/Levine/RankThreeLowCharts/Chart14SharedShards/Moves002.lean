import Levine.RankThreeLowCharts.Chart14SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart14
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 13124 13156 :=
  @SpaceCensus.CensusTable.tile moveAndRange 13124 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 13156 13188 :=
  @SpaceCensus.CensusTable.tile moveAndRange 13156 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 13124 13188 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart14
