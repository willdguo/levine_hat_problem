import Levine.RankThreeLowCharts.Chart261SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart261
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile7_0 : Holds moveAndRange 52366 52398 :=
  @SpaceCensus.CensusTable.tile moveAndRange 52366 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 52398 52408 :=
  @SpaceCensus.CensusTable.tile moveAndRange 52398 10 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 52366 52408 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart261
