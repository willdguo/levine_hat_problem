import Levine.RankThreeLowCharts.Chart235SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart235
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds moveAndRange 47679 47711 :=
  @SpaceCensus.CensusTable.tile moveAndRange 47679 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 47711 47743 :=
  @SpaceCensus.CensusTable.tile moveAndRange 47711 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 47679 47743 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

end Levine.RankThreeLowCharts.Chart235
