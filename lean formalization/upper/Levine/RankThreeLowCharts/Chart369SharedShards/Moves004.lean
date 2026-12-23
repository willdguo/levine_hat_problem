import Levine.RankThreeLowCharts.Chart369SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart369
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 63638 63668 :=
  @SpaceCensus.CensusTable.tile moveAndRange 63638 30 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 63638 63668 :=
  tile4_0

end Levine.RankThreeLowCharts.Chart369
