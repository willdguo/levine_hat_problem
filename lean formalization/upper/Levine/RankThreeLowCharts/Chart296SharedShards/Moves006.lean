import Levine.RankThreeLowCharts.Chart296SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart296
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds moveAndRange 58761 58793 :=
  @SpaceCensus.CensusTable.tile moveAndRange 58761 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 58793 58825 :=
  @SpaceCensus.CensusTable.tile moveAndRange 58793 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 58761 58825 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

end Levine.RankThreeLowCharts.Chart296
