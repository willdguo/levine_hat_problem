import Levine.RankThreeLowCharts.Chart264SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart264
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 54276 54308 :=
  @SpaceCensus.CensusTable.tile moveAndRange 54276 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 54308 54340 :=
  @SpaceCensus.CensusTable.tile moveAndRange 54308 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 54276 54340 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart264
