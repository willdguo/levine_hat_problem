import Levine.RankThreeLowCharts.Chart260SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart260
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 51520 51552 :=
  @SpaceCensus.CensusTable.tile moveAndRange 51520 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 51552 51584 :=
  @SpaceCensus.CensusTable.tile moveAndRange 51552 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 51520 51584 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart260
