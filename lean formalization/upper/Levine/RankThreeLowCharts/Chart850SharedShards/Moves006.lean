import Levine.RankThreeLowCharts.Chart850SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart850
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds moveAndRange 99379 99411 :=
  @SpaceCensus.CensusTable.tile moveAndRange 99379 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 99411 99443 :=
  @SpaceCensus.CensusTable.tile moveAndRange 99411 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 99379 99443 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

end Levine.RankThreeLowCharts.Chart850
