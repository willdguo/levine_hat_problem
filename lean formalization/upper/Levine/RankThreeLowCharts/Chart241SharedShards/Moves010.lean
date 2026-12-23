import Levine.RankThreeLowCharts.Chart241SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart241
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile10_0 : Holds moveAndRange 49346 49378 :=
  @SpaceCensus.CensusTable.tile moveAndRange 49346 32 (by kernel_check_true)

private theorem tile10_1 : Holds moveAndRange 49378 49410 :=
  @SpaceCensus.CensusTable.tile moveAndRange 49378 32 (by kernel_check_true)

theorem movesRange10 : Holds moveAndRange 49346 49410 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

end Levine.RankThreeLowCharts.Chart241
