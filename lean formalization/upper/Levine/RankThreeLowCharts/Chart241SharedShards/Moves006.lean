import Levine.RankThreeLowCharts.Chart241SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart241
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds moveAndRange 49090 49122 :=
  @SpaceCensus.CensusTable.tile moveAndRange 49090 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 49122 49154 :=
  @SpaceCensus.CensusTable.tile moveAndRange 49122 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 49090 49154 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

end Levine.RankThreeLowCharts.Chart241
