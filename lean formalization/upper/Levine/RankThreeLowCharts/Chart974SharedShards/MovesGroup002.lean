import Levine.RankThreeLowCharts.Chart974SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart974
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 102432 102464 :=
  @SpaceCensus.CensusTable.tile moveAndRange 102432 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 102464 102494 :=
  @SpaceCensus.CensusTable.tile moveAndRange 102464 30 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 102432 102494 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart974
