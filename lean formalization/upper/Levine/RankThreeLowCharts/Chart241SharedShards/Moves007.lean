import Levine.RankThreeLowCharts.Chart241SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart241
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile7_0 : Holds moveAndRange 49154 49186 :=
  @SpaceCensus.CensusTable.tile moveAndRange 49154 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 49186 49218 :=
  @SpaceCensus.CensusTable.tile moveAndRange 49186 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 49154 49218 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart241
