import Levine.RankThreeLowCharts.Chart990SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart990
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 103284 103316 :=
  @SpaceCensus.CensusTable.tile moveAndRange 103284 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 103316 103348 :=
  @SpaceCensus.CensusTable.tile moveAndRange 103316 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 103284 103348 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart990
