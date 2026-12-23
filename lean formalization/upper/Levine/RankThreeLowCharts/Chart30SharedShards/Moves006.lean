import Levine.RankThreeLowCharts.Chart30SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart30
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds moveAndRange 17710 17742 :=
  @SpaceCensus.CensusTable.tile moveAndRange 17710 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 17742 17774 :=
  @SpaceCensus.CensusTable.tile moveAndRange 17742 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 17710 17774 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

end Levine.RankThreeLowCharts.Chart30
