import Levine.RankThreeLowCharts.Chart296SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart296
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 58633 58665 :=
  @SpaceCensus.CensusTable.tile moveAndRange 58633 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 58665 58697 :=
  @SpaceCensus.CensusTable.tile moveAndRange 58665 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 58633 58697 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart296
