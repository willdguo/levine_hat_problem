import Levine.RankThreeLowCharts.Chart261SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart261
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 52046 52078 :=
  @SpaceCensus.CensusTable.tile moveAndRange 52046 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 52078 52110 :=
  @SpaceCensus.CensusTable.tile moveAndRange 52078 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 52046 52110 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart261
