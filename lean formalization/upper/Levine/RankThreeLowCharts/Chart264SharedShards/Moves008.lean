import Levine.RankThreeLowCharts.Chart264SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart264
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 54724 54756 :=
  @SpaceCensus.CensusTable.tile moveAndRange 54724 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 54756 54788 :=
  @SpaceCensus.CensusTable.tile moveAndRange 54756 32 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 54724 54788 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart264
