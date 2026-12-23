import Levine.RankThreeLowCharts.Chart516SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart516
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds moveAndRange 81341 81373 :=
  @SpaceCensus.CensusTable.tile moveAndRange 81341 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 81373 81405 :=
  @SpaceCensus.CensusTable.tile moveAndRange 81373 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 81341 81405 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

end Levine.RankThreeLowCharts.Chart516
