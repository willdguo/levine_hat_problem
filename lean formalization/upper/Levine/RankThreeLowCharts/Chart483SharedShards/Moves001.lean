import Levine.RankThreeLowCharts.Chart483SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart483
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 77355 77387 :=
  @SpaceCensus.CensusTable.tile moveAndRange 77355 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 77387 77419 :=
  @SpaceCensus.CensusTable.tile moveAndRange 77387 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 77355 77419 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart483
