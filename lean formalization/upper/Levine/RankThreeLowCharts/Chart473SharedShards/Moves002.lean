import Levine.RankThreeLowCharts.Chart473SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart473
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 76252 76284 :=
  @SpaceCensus.CensusTable.tile moveAndRange 76252 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 76284 76316 :=
  @SpaceCensus.CensusTable.tile moveAndRange 76284 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 76252 76316 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart473
