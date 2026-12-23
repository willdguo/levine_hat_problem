import Levine.RankThreeLowCharts.Chart190SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart190
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 43709 43741 :=
  @SpaceCensus.CensusTable.tile moveAndRange 43709 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 43741 43773 :=
  @SpaceCensus.CensusTable.tile moveAndRange 43741 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 43709 43773 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart190
