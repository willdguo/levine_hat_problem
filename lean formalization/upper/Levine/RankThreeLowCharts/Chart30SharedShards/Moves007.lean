import Levine.RankThreeLowCharts.Chart30SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart30
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile7_0 : Holds moveAndRange 17774 17806 :=
  @SpaceCensus.CensusTable.tile moveAndRange 17774 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 17806 17838 :=
  @SpaceCensus.CensusTable.tile moveAndRange 17806 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 17774 17838 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart30
