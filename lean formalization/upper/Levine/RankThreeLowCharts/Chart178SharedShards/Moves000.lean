import Levine.RankThreeLowCharts.Chart178SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart178
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 41523 41555 :=
  @SpaceCensus.CensusTable.tile moveAndRange 41523 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 41555 41587 :=
  @SpaceCensus.CensusTable.tile moveAndRange 41555 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 41523 41587 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart178
