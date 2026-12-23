import Levine.RankThreeLowCharts.Chart434SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart434
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 69282 69314 :=
  @SpaceCensus.CensusTable.tile moveAndRange 69282 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 69314 69346 :=
  @SpaceCensus.CensusTable.tile moveAndRange 69314 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 69282 69346 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart434
