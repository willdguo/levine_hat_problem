import Levine.RankThreeLowCharts.Chart24SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart24
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 16730 16762 :=
  @SpaceCensus.CensusTable.tile moveAndRange 16730 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 16762 16794 :=
  @SpaceCensus.CensusTable.tile moveAndRange 16762 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 16730 16794 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart24
