import Levine.RankThreeLowCharts.Chart575SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart575
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds moveAndRange 85586 85603 :=
  @SpaceCensus.CensusTable.tile moveAndRange 85586 17 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 85586 85603 :=
  tile6_0

end Levine.RankThreeLowCharts.Chart575
