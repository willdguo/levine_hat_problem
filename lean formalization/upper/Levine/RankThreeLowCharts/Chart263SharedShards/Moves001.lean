import Levine.RankThreeLowCharts.Chart263SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart263
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 53494 53526 :=
  @SpaceCensus.CensusTable.tile moveAndRange 53494 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 53526 53558 :=
  @SpaceCensus.CensusTable.tile moveAndRange 53526 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 53494 53558 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart263
