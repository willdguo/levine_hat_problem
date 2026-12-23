import Levine.RankThreeLowCharts.Chart235SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart235
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile7_0 : Holds moveAndRange 47743 47775 :=
  @SpaceCensus.CensusTable.tile moveAndRange 47743 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 47775 47807 :=
  @SpaceCensus.CensusTable.tile moveAndRange 47775 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 47743 47807 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart235
