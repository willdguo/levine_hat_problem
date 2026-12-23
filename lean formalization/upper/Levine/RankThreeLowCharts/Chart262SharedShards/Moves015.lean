import Levine.RankThreeLowCharts.Chart262SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart262
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds moveAndRange 53368 53400 :=
  @SpaceCensus.CensusTable.tile moveAndRange 53368 32 (by kernel_check_true)

private theorem tile15_1 : Holds moveAndRange 53400 53430 :=
  @SpaceCensus.CensusTable.tile moveAndRange 53400 30 (by kernel_check_true)

theorem movesRange15 : Holds moveAndRange 53368 53430 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

end Levine.RankThreeLowCharts.Chart262
