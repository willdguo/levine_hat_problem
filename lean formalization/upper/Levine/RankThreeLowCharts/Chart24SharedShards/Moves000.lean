import Levine.RankThreeLowCharts.Chart24SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart24
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 16474 16506 :=
  @SpaceCensus.CensusTable.tile moveAndRange 16474 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 16506 16538 :=
  @SpaceCensus.CensusTable.tile moveAndRange 16506 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 16474 16538 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart24
