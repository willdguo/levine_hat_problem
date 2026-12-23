import Levine.RankThreeLowCharts.Chart262SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart262
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 52536 52568 :=
  @SpaceCensus.CensusTable.tile moveAndRange 52536 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 52568 52600 :=
  @SpaceCensus.CensusTable.tile moveAndRange 52568 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 52536 52600 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart262
