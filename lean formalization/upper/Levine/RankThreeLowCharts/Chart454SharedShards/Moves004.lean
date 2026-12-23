import Levine.RankThreeLowCharts.Chart454SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart454
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 73933 73965 :=
  @SpaceCensus.CensusTable.tile moveAndRange 73933 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 73965 73997 :=
  @SpaceCensus.CensusTable.tile moveAndRange 73965 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 73933 73997 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart454
