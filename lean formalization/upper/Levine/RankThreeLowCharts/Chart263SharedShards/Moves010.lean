import Levine.RankThreeLowCharts.Chart263SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart263
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile10_0 : Holds moveAndRange 54070 54102 :=
  @SpaceCensus.CensusTable.tile moveAndRange 54070 32 (by kernel_check_true)

private theorem tile10_1 : Holds moveAndRange 54102 54134 :=
  @SpaceCensus.CensusTable.tile moveAndRange 54102 32 (by kernel_check_true)

theorem movesRange10 : Holds moveAndRange 54070 54134 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

end Levine.RankThreeLowCharts.Chart263
