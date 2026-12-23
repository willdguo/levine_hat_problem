import Levine.RankThreeLowCharts.Chart264SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart264
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile13_0 : Holds moveAndRange 55044 55076 :=
  @SpaceCensus.CensusTable.tile moveAndRange 55044 32 (by kernel_check_true)

private theorem tile13_1 : Holds moveAndRange 55076 55108 :=
  @SpaceCensus.CensusTable.tile moveAndRange 55076 32 (by kernel_check_true)

theorem movesRange13 : Holds moveAndRange 55044 55108 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

end Levine.RankThreeLowCharts.Chart264
