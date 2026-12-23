import Levine.RankThreeLowCharts.Chart235SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart235
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile13_0 : Holds moveAndRange 48127 48158 :=
  @SpaceCensus.CensusTable.tile moveAndRange 48127 31 (by kernel_check_true)

theorem movesRange13 : Holds moveAndRange 48127 48158 :=
  tile13_0

end Levine.RankThreeLowCharts.Chart235
