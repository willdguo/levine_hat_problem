import Levine.RankThreeLowCharts.Chart16SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart16
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 13592 13624 :=
  @SpaceCensus.CensusTable.tile moveAndRange 13592 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 13624 13656 :=
  @SpaceCensus.CensusTable.tile moveAndRange 13624 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 13592 13656 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart16
