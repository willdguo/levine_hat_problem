import Levine.RankThreeLowCharts.Chart483SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart483
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 77291 77323 :=
  @SpaceCensus.CensusTable.tile moveAndRange 77291 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 77323 77355 :=
  @SpaceCensus.CensusTable.tile moveAndRange 77323 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 77291 77355 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart483
