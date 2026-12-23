import Levine.RankThreeLowCharts.Chart195SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart195
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 44327 44359 :=
  @SpaceCensus.CensusTable.tile moveAndRange 44327 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 44359 44385 :=
  @SpaceCensus.CensusTable.tile moveAndRange 44359 26 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 44327 44385 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart195
