import Levine.RankThreeLowCharts.Chart99SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart99
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds moveAndRange 33472 33504 :=
  @SpaceCensus.CensusTable.tile moveAndRange 33472 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 33504 33536 :=
  @SpaceCensus.CensusTable.tile moveAndRange 33504 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 33472 33536 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

end Levine.RankThreeLowCharts.Chart99
