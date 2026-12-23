import Levine.RankThreeLowCharts.Chart516SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart516
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile13_0 : Holds moveAndRange 81789 81821 :=
  @SpaceCensus.CensusTable.tile moveAndRange 81789 32 (by kernel_check_true)

private theorem tile13_1 : Holds moveAndRange 81821 81831 :=
  @SpaceCensus.CensusTable.tile moveAndRange 81821 10 (by kernel_check_true)

theorem movesRange13 : Holds moveAndRange 81789 81831 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

end Levine.RankThreeLowCharts.Chart516
