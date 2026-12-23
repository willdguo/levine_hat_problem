import Levine.RankThreeLowCharts.Chart260SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart260
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 51456 51488 :=
  @SpaceCensus.CensusTable.tile moveAndRange 51456 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 51488 51520 :=
  @SpaceCensus.CensusTable.tile moveAndRange 51488 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 51456 51520 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart260
