import Levine.RankThreeLowCharts.Chart296SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart296
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 58505 58537 :=
  @SpaceCensus.CensusTable.tile moveAndRange 58505 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 58537 58569 :=
  @SpaceCensus.CensusTable.tile moveAndRange 58537 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 58505 58569 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart296
