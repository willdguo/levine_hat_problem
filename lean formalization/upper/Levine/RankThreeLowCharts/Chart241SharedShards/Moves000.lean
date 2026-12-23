import Levine.RankThreeLowCharts.Chart241SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart241
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 48706 48738 :=
  @SpaceCensus.CensusTable.tile moveAndRange 48706 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 48738 48770 :=
  @SpaceCensus.CensusTable.tile moveAndRange 48738 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 48706 48770 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart241
