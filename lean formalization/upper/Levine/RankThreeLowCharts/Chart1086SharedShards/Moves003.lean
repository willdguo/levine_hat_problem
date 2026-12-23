import Levine.RankThreeLowCharts.Chart1086SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1086
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 108951 108973 :=
  @SpaceCensus.CensusTable.tile moveAndRange 108951 22 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 108951 108973 :=
  tile3_0

end Levine.RankThreeLowCharts.Chart1086
