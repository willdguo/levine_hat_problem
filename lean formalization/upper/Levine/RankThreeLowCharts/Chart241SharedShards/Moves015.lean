import Levine.RankThreeLowCharts.Chart241SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart241
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds moveAndRange 49666 49685 :=
  @SpaceCensus.CensusTable.tile moveAndRange 49666 19 (by kernel_check_true)

theorem movesRange15 : Holds moveAndRange 49666 49685 :=
  tile15_0

end Levine.RankThreeLowCharts.Chart241
