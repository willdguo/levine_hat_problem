import Levine.RankThreeLowCharts.Chart13SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart13
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 12939 12971 :=
  @SpaceCensus.CensusTable.tile moveAndRange 12939 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 12971 12996 :=
  @SpaceCensus.CensusTable.tile moveAndRange 12971 25 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 12939 12996 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart13
