import Levine.RankThreeLowCharts.Chart100SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart100
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 33634 33666 :=
  @SpaceCensus.CensusTable.tile moveAndRange 33634 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 33666 33698 :=
  @SpaceCensus.CensusTable.tile moveAndRange 33666 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 33634 33698 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart100
