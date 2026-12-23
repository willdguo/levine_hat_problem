import Levine.RankThreeLowCharts.Chart770SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart770
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 94815 94847 :=
  @SpaceCensus.CensusTable.tile moveAndRange 94815 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 94847 94879 :=
  @SpaceCensus.CensusTable.tile moveAndRange 94847 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 94815 94879 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart770
