import Levine.RankThreeLowCharts.Chart241SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart241
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds moveAndRange 49282 49314 :=
  @SpaceCensus.CensusTable.tile moveAndRange 49282 32 (by kernel_check_true)

private theorem tile9_1 : Holds moveAndRange 49314 49346 :=
  @SpaceCensus.CensusTable.tile moveAndRange 49314 32 (by kernel_check_true)

theorem movesRange9 : Holds moveAndRange 49282 49346 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

end Levine.RankThreeLowCharts.Chart241
