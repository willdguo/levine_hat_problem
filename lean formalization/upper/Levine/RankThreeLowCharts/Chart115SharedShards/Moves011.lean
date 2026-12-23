import Levine.RankThreeLowCharts.Chart115SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart115
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile11_0 : Holds moveAndRange 37141 37173 :=
  @SpaceCensus.CensusTable.tile moveAndRange 37141 32 (by kernel_check_true)

private theorem tile11_1 : Holds moveAndRange 37173 37205 :=
  @SpaceCensus.CensusTable.tile moveAndRange 37173 32 (by kernel_check_true)

theorem movesRange11 : Holds moveAndRange 37141 37205 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart115
