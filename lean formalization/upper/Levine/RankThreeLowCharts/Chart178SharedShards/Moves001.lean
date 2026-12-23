import Levine.RankThreeLowCharts.Chart178SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart178
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 41587 41619 :=
  @SpaceCensus.CensusTable.tile moveAndRange 41587 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 41619 41651 :=
  @SpaceCensus.CensusTable.tile moveAndRange 41619 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 41587 41651 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart178
