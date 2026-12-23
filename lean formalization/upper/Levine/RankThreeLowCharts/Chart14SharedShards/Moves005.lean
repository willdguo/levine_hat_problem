import Levine.RankThreeLowCharts.Chart14SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart14
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 13316 13348 :=
  @SpaceCensus.CensusTable.tile moveAndRange 13316 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 13348 13380 :=
  @SpaceCensus.CensusTable.tile moveAndRange 13348 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 13316 13380 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart14
