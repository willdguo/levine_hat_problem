import Levine.RankThreeLowCharts.Chart30SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart30
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 17838 17870 :=
  @SpaceCensus.CensusTable.tile moveAndRange 17838 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 17870 17902 :=
  @SpaceCensus.CensusTable.tile moveAndRange 17870 32 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 17838 17902 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart30
