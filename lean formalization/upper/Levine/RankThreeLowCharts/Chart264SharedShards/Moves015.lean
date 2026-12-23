import Levine.RankThreeLowCharts.Chart264SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart264
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds moveAndRange 55172 55197 :=
  @SpaceCensus.CensusTable.tile moveAndRange 55172 25 (by kernel_check_true)

theorem movesRange15 : Holds moveAndRange 55172 55197 :=
  tile15_0

end Levine.RankThreeLowCharts.Chart264
