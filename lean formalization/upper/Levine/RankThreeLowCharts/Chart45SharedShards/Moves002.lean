import Levine.RankThreeLowCharts.Chart45SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart45
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 19940 19972 :=
  @SpaceCensus.CensusTable.tile moveAndRange 19940 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 19972 20004 :=
  @SpaceCensus.CensusTable.tile moveAndRange 19972 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 19940 20004 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart45
