import Levine.RankThreeLowCharts.Chart24SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart24
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 16666 16698 :=
  @SpaceCensus.CensusTable.tile moveAndRange 16666 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 16698 16730 :=
  @SpaceCensus.CensusTable.tile moveAndRange 16698 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 16666 16730 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart24
