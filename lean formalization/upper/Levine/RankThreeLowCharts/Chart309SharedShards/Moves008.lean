import Levine.RankThreeLowCharts.Chart309SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart309
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 61149 61181 :=
  @SpaceCensus.CensusTable.tile moveAndRange 61149 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 61181 61213 :=
  @SpaceCensus.CensusTable.tile moveAndRange 61181 32 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 61149 61213 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart309
