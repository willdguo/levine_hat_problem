import Levine.RankThreeLowCharts.Chart424SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart424
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds moveAndRange 67987 67995 :=
  @SpaceCensus.CensusTable.tile moveAndRange 67987 8 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 67987 67995 :=
  tile6_0

end Levine.RankThreeLowCharts.Chart424
