import Levine.RankThreeLowCharts.Chart235SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart235
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile10_0 : Holds moveAndRange 47935 47967 :=
  @SpaceCensus.CensusTable.tile moveAndRange 47935 32 (by kernel_check_true)

private theorem tile10_1 : Holds moveAndRange 47967 47999 :=
  @SpaceCensus.CensusTable.tile moveAndRange 47967 32 (by kernel_check_true)

theorem movesRange10 : Holds moveAndRange 47935 47999 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

end Levine.RankThreeLowCharts.Chart235
