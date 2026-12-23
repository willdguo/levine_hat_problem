import Levine.RankThreeLowCharts.Chart986SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart986
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 102916 102948 :=
  @SpaceCensus.CensusTable.tile moveAndRange 102916 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 102948 102980 :=
  @SpaceCensus.CensusTable.tile moveAndRange 102948 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 102916 102980 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart986
