import Levine.RankThreeLowCharts.Chart625SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart625
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 87221 87253 :=
  @SpaceCensus.CensusTable.tile moveAndRange 87221 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 87253 87285 :=
  @SpaceCensus.CensusTable.tile moveAndRange 87253 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 87221 87285 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart625
