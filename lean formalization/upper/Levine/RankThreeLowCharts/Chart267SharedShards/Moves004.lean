import Levine.RankThreeLowCharts.Chart267SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart267
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 56427 56459 :=
  @SpaceCensus.CensusTable.tile moveAndRange 56427 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 56427 56459 :=
  tile4_0

end Levine.RankThreeLowCharts.Chart267
