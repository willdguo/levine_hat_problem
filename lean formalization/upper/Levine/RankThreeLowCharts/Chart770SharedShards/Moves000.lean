import Levine.RankThreeLowCharts.Chart770SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart770
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 94623 94655 :=
  @SpaceCensus.CensusTable.tile moveAndRange 94623 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 94655 94687 :=
  @SpaceCensus.CensusTable.tile moveAndRange 94655 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 94623 94687 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart770
