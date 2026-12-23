import Levine.RankThreeLowCharts.Chart395SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart395
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 66378 66410 :=
  @SpaceCensus.CensusTable.tile moveAndRange 66378 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 66410 66442 :=
  @SpaceCensus.CensusTable.tile moveAndRange 66410 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 66378 66442 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart395
