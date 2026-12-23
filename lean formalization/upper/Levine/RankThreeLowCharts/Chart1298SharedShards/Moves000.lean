import Levine.RankThreeLowCharts.Chart1298SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1298
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 112731 112763 :=
  @SpaceCensus.CensusTable.tile moveAndRange 112731 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 112763 112795 :=
  @SpaceCensus.CensusTable.tile moveAndRange 112763 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 112731 112795 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart1298
