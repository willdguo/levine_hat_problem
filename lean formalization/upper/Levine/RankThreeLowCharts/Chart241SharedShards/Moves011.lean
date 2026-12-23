import Levine.RankThreeLowCharts.Chart241SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart241
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile11_0 : Holds moveAndRange 49410 49442 :=
  @SpaceCensus.CensusTable.tile moveAndRange 49410 32 (by kernel_check_true)

private theorem tile11_1 : Holds moveAndRange 49442 49474 :=
  @SpaceCensus.CensusTable.tile moveAndRange 49442 32 (by kernel_check_true)

theorem movesRange11 : Holds moveAndRange 49410 49474 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart241
