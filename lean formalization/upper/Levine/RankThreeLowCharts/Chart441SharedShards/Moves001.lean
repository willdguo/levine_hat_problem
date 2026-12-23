import Levine.RankThreeLowCharts.Chart441SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart441
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 72439 72471 :=
  @SpaceCensus.CensusTable.tile moveAndRange 72439 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 72471 72503 :=
  @SpaceCensus.CensusTable.tile moveAndRange 72471 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 72439 72503 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart441
