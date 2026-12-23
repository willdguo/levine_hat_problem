import Levine.RankThreeLowCharts.Chart296SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart296
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 58377 58409 :=
  @SpaceCensus.CensusTable.tile moveAndRange 58377 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 58409 58441 :=
  @SpaceCensus.CensusTable.tile moveAndRange 58409 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 58377 58441 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart296
