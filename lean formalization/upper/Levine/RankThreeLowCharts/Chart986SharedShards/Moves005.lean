import Levine.RankThreeLowCharts.Chart986SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart986
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 103236 103268 :=
  @SpaceCensus.CensusTable.tile moveAndRange 103236 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 103268 103284 :=
  @SpaceCensus.CensusTable.tile moveAndRange 103268 16 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 103236 103284 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart986
