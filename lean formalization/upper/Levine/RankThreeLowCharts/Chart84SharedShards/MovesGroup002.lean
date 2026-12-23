import Levine.RankThreeLowCharts.Chart84SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart84
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 30795 30827 :=
  @SpaceCensus.CensusTable.tile moveAndRange 30795 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 30827 30847 :=
  @SpaceCensus.CensusTable.tile moveAndRange 30827 20 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 30795 30847 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart84
