import Levine.RankThreeLowCharts.Chart296SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart296
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 58569 58601 :=
  @SpaceCensus.CensusTable.tile moveAndRange 58569 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 58601 58633 :=
  @SpaceCensus.CensusTable.tile moveAndRange 58601 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 58569 58633 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart296
