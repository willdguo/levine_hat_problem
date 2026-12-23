import Levine.RankThreeLowCharts.Chart369SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart369
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 63382 63414 :=
  @SpaceCensus.CensusTable.tile moveAndRange 63382 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 63414 63446 :=
  @SpaceCensus.CensusTable.tile moveAndRange 63414 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 63382 63446 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart369
