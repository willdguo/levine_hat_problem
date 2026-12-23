import Levine.RankThreeLowCharts.Chart296SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart296
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile7_0 : Holds moveAndRange 58825 58854 :=
  @SpaceCensus.CensusTable.tile moveAndRange 58825 29 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 58825 58854 :=
  tile7_0

end Levine.RankThreeLowCharts.Chart296
