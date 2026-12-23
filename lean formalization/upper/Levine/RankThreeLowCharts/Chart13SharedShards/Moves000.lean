import Levine.RankThreeLowCharts.Chart13SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart13
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 12811 12843 :=
  @SpaceCensus.CensusTable.tile moveAndRange 12811 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 12843 12875 :=
  @SpaceCensus.CensusTable.tile moveAndRange 12843 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 12811 12875 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart13
