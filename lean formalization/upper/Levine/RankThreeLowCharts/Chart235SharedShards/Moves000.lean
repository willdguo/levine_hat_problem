import Levine.RankThreeLowCharts.Chart235SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart235
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 47295 47327 :=
  @SpaceCensus.CensusTable.tile moveAndRange 47295 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 47327 47359 :=
  @SpaceCensus.CensusTable.tile moveAndRange 47327 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 47295 47359 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart235
