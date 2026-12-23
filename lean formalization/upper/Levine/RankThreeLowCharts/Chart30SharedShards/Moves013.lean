import Levine.RankThreeLowCharts.Chart30SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart30
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile13_0 : Holds moveAndRange 18158 18190 :=
  @SpaceCensus.CensusTable.tile moveAndRange 18158 32 (by kernel_check_true)

private theorem tile13_1 : Holds moveAndRange 18190 18208 :=
  @SpaceCensus.CensusTable.tile moveAndRange 18190 18 (by kernel_check_true)

theorem movesRange13 : Holds moveAndRange 18158 18208 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

end Levine.RankThreeLowCharts.Chart30
