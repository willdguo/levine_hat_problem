import Levine.RankThreeLowCharts.Chart161SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart161
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 40226 40258 :=
  @SpaceCensus.CensusTable.tile moveAndRange 40226 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 40258 40290 :=
  @SpaceCensus.CensusTable.tile moveAndRange 40258 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 40226 40290 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart161
