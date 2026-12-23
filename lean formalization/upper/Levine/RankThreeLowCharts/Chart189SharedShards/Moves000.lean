import Levine.RankThreeLowCharts.Chart189SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart189
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 43178 43210 :=
  @SpaceCensus.CensusTable.tile moveAndRange 43178 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 43210 43242 :=
  @SpaceCensus.CensusTable.tile moveAndRange 43210 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 43178 43242 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart189
