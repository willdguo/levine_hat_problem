import Levine.RankThreeLowCharts.Chart500SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart500
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 79294 79326 :=
  @SpaceCensus.CensusTable.tile moveAndRange 79294 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 79326 79358 :=
  @SpaceCensus.CensusTable.tile moveAndRange 79326 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 79294 79358 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart500
