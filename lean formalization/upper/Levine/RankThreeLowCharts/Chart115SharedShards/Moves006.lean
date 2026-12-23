import Levine.RankThreeLowCharts.Chart115SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart115
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds moveAndRange 36821 36853 :=
  @SpaceCensus.CensusTable.tile moveAndRange 36821 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 36853 36885 :=
  @SpaceCensus.CensusTable.tile moveAndRange 36853 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 36821 36885 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

end Levine.RankThreeLowCharts.Chart115
