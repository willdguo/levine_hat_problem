import Levine.RankThreeLowCharts.Chart235SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart235
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds moveAndRange 48063 48095 :=
  @SpaceCensus.CensusTable.tile moveAndRange 48063 32 (by kernel_check_true)

private theorem tile12_1 : Holds moveAndRange 48095 48127 :=
  @SpaceCensus.CensusTable.tile moveAndRange 48095 32 (by kernel_check_true)

theorem movesRange12 : Holds moveAndRange 48063 48127 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

end Levine.RankThreeLowCharts.Chart235
