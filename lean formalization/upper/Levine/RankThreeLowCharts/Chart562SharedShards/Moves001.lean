import Levine.RankThreeLowCharts.Chart562SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart562
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 84261 84293 :=
  @SpaceCensus.CensusTable.tile moveAndRange 84261 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 84293 84325 :=
  @SpaceCensus.CensusTable.tile moveAndRange 84293 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 84261 84325 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart562
