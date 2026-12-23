import Levine.RankThreeLowCharts.Chart195SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart195
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 44263 44295 :=
  @SpaceCensus.CensusTable.tile moveAndRange 44263 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 44295 44327 :=
  @SpaceCensus.CensusTable.tile moveAndRange 44295 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 44263 44327 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart195
