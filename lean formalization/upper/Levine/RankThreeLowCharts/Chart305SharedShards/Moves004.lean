import Levine.RankThreeLowCharts.Chart305SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart305
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 59559 59591 :=
  @SpaceCensus.CensusTable.tile moveAndRange 59559 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 59591 59623 :=
  @SpaceCensus.CensusTable.tile moveAndRange 59591 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 59559 59623 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart305
