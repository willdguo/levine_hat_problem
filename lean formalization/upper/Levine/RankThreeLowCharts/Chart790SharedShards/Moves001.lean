import Levine.RankThreeLowCharts.Chart790SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart790
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 96469 96501 :=
  @SpaceCensus.CensusTable.tile moveAndRange 96469 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 96501 96533 :=
  @SpaceCensus.CensusTable.tile moveAndRange 96501 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 96469 96533 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart790
