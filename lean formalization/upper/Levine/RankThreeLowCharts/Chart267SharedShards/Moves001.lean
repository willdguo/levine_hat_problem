import Levine.RankThreeLowCharts.Chart267SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart267
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 56235 56267 :=
  @SpaceCensus.CensusTable.tile moveAndRange 56235 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 56267 56299 :=
  @SpaceCensus.CensusTable.tile moveAndRange 56267 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 56235 56299 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart267
