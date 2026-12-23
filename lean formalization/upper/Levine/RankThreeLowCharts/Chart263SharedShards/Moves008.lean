import Levine.RankThreeLowCharts.Chart263SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart263
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 53942 53974 :=
  @SpaceCensus.CensusTable.tile moveAndRange 53942 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 53974 54006 :=
  @SpaceCensus.CensusTable.tile moveAndRange 53974 32 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 53942 54006 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart263
