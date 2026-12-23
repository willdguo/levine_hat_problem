import Levine.RankThreeLowCharts.Chart261SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart261
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 51918 51950 :=
  @SpaceCensus.CensusTable.tile moveAndRange 51918 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 51950 51982 :=
  @SpaceCensus.CensusTable.tile moveAndRange 51950 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 51918 51982 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart261
