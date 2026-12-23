import Levine.RankThreeLowCharts.Chart438SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart438
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 71878 71906 :=
  @SpaceCensus.CensusTable.tile moveAndRange 71878 28 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 71878 71906 :=
  tile3_0

end Levine.RankThreeLowCharts.Chart438
