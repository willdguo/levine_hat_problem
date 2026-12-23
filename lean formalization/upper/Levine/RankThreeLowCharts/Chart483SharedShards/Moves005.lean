import Levine.RankThreeLowCharts.Chart483SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart483
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 77611 77631 :=
  @SpaceCensus.CensusTable.tile moveAndRange 77611 20 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 77611 77631 :=
  tile5_0

end Levine.RankThreeLowCharts.Chart483
