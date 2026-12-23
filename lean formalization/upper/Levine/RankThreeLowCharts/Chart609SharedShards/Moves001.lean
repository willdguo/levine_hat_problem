import Levine.RankThreeLowCharts.Chart609SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart609
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 86290 86322 :=
  @SpaceCensus.CensusTable.tile moveAndRange 86290 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 86322 86354 :=
  @SpaceCensus.CensusTable.tile moveAndRange 86322 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 86290 86354 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart609
