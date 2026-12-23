import Levine.RankThreeLowCharts.Chart241SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart241
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds moveAndRange 49474 49506 :=
  @SpaceCensus.CensusTable.tile moveAndRange 49474 32 (by kernel_check_true)

private theorem tile12_1 : Holds moveAndRange 49506 49538 :=
  @SpaceCensus.CensusTable.tile moveAndRange 49506 32 (by kernel_check_true)

theorem movesRange12 : Holds moveAndRange 49474 49538 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

end Levine.RankThreeLowCharts.Chart241
