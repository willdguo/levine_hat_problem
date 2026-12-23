import Levine.RankThreeLowCharts.Chart30SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart30
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 17390 17422 :=
  @SpaceCensus.CensusTable.tile moveAndRange 17390 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 17422 17454 :=
  @SpaceCensus.CensusTable.tile moveAndRange 17422 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 17390 17454 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart30
