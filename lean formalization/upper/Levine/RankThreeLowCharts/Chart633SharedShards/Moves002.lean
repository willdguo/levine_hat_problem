import Levine.RankThreeLowCharts.Chart633SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart633
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 88459 88491 :=
  @SpaceCensus.CensusTable.tile moveAndRange 88459 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 88491 88523 :=
  @SpaceCensus.CensusTable.tile moveAndRange 88491 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 88459 88523 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart633
