import Levine.RankThreeLowCharts.Chart441SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart441
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 72503 72535 :=
  @SpaceCensus.CensusTable.tile moveAndRange 72503 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 72535 72567 :=
  @SpaceCensus.CensusTable.tile moveAndRange 72535 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 72503 72567 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart441
