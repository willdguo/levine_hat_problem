import Levine.RankThreeLowCharts.Chart197SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart197
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds moveAndRange 45153 45185 :=
  @SpaceCensus.CensusTable.tile moveAndRange 45153 32 (by kernel_check_true)

private theorem tile12_1 : Holds moveAndRange 45185 45193 :=
  @SpaceCensus.CensusTable.tile moveAndRange 45185 8 (by kernel_check_true)

theorem movesRange12 : Holds moveAndRange 45153 45193 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

end Levine.RankThreeLowCharts.Chart197
