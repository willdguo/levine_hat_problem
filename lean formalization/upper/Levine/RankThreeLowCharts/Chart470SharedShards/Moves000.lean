import Levine.RankThreeLowCharts.Chart470SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart470
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 75467 75499 :=
  @SpaceCensus.CensusTable.tile moveAndRange 75467 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 75499 75531 :=
  @SpaceCensus.CensusTable.tile moveAndRange 75499 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 75467 75531 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart470
